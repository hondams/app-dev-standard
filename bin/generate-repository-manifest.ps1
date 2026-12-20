[CmdletBinding()]
param(
    # Commit to analyze. Defaults to the current HEAD.
    [string]$Commit = "HEAD"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

# ------------------------------------------------------------
# 1. Locate Git repository root
# ------------------------------------------------------------

$repoRootOutput = & git -C $PSScriptRoot rev-parse --show-toplevel 2>&1

if ($LASTEXITCODE -ne 0) {
    throw "Git repository root could not be determined."
}

$repoRoot = ([string]$repoRootOutput).Trim()

if (-not $repoRoot) {
    throw "Git repository root is empty."
}

Write-Host "Repository: $repoRoot"

# ------------------------------------------------------------
# 2. Resolve target commit
# ------------------------------------------------------------

$commitOutput = & git -C $repoRoot rev-parse --verify "$Commit^{commit}" 2>&1

if ($LASTEXITCODE -ne 0) {
    throw "Invalid commit: $Commit"
}

$commitSha = ([string]$commitOutput).Trim()

if ($commitSha -notmatch '^(?:[0-9a-f]{40}|[0-9a-f]{64})$') {
    throw "Invalid commit SHA format: $commitSha"
}

# Get tree SHA.

$treeOutput = & git -C $repoRoot rev-parse "$commitSha^{tree}" 2>&1

if ($LASTEXITCODE -ne 0) {
    throw "Git tree SHA could not be determined."
}

$treeSha = ([string]$treeOutput).Trim()

if ($treeSha -notmatch '^(?:[0-9a-f]{40}|[0-9a-f]{64})$') {
    throw "Invalid tree SHA format: $treeSha"
}

# ------------------------------------------------------------
# 3. Get repository metadata
# ------------------------------------------------------------

$branch = ""

$branchOutput = & git -C $repoRoot symbolic-ref --quiet --short HEAD 2>$null

if ($LASTEXITCODE -eq 0) {
    $branch = ([string]$branchOutput).Trim()
}

$remoteUrl = ""

$remoteOutput = & git -C $repoRoot remote get-url origin 2>$null

if ($LASTEXITCODE -eq 0) {
    $remoteUrl = ([string]$remoteOutput).Trim()
}

$repositoryName = Split-Path $repoRoot -Leaf

# ------------------------------------------------------------
# 4. Get recursively tracked files from target commit
# ------------------------------------------------------------

Write-Host "Reading Git tree..."

$treeLines = @(
    & git -C $repoRoot `
        -c core.quotePath=false `
        ls-tree -r -l --full-tree $commitSha 2>&1
)

if ($LASTEXITCODE -ne 0) {
    throw "Git tree listing failed."
}

if ($treeLines.Count -eq 0) {
    throw "Git tree listing is empty."
}

$files = @()

$seenPaths = New-Object 'System.Collections.Generic.List[string]'

foreach ($line in $treeLines) {

    $line = [string]$line

    # Expected format:
    # mode type object_sha size<TAB>path
    #
    # IMPORTANT:
    # The size field is right-aligned by Git.
    # Multiple spaces must be accepted.
    #
    # Newline-containing Git paths cannot be represented
    # safely by this line-oriented parser.
    # Such entries cause generation to fail.

    $match = [regex]::Match(
        $line,
        '^(?<mode>\d{6}) (?<type>\w+) (?<sha>(?:[0-9a-f]{40}|[0-9a-f]{64})) +(?<size>-|[0-9]+)\t(?<path>.+)$'
    )

    if (-not $match.Success) {
        throw "Unexpected or unsupported Git tree entry: $line"
    }

    $mode = $match.Groups["mode"].Value
    $objectType = $match.Groups["type"].Value
    $blobSha = $match.Groups["sha"].Value
    $sizeText = $match.Groups["size"].Value
    $path = $match.Groups["path"].Value

    # Exclude the manifest itself to avoid self-reference.

    if ($path -eq ".chatgpt/repository-manifest.json") {
        continue
    }

    if ($seenPaths.Contains($path)) {
        throw "Duplicate repository path detected: $path"
    }

    $seenPaths.Add($path)

    $sizeBytes = $null

    # --------------------------------------------------------
    # 4.1 Verify Git object type
    # --------------------------------------------------------

    $typeOutput = & git -C $repoRoot cat-file -t $blobSha 2>&1

    if ($LASTEXITCODE -ne 0) {
        throw "Git object could not be read: $path"
    }

    $actualObjectType = ([string]$typeOutput).Trim()

    if ($actualObjectType -ne $objectType) {
        throw "Git object type mismatch: $path"
    }

    # --------------------------------------------------------
    # 4.2 Verify actual blob size
    # --------------------------------------------------------

    if ($objectType -eq "blob") {

        if ($sizeText -eq "-") {
            throw "Blob size is missing: $path"
        }

        $listedSize = [long]0

        $parseSuccess = [long]::TryParse(
            $sizeText,
            [System.Globalization.NumberStyles]::None,
            [System.Globalization.CultureInfo]::InvariantCulture,
            [ref]$listedSize
        )

        if (-not $parseSuccess) {
            throw "Invalid listed file size: $path"
        }

        # Obtain the authoritative size from Git's object database.

        $actualSizeOutput = & git -C $repoRoot cat-file -s $blobSha 2>&1

        if ($LASTEXITCODE -ne 0) {
            throw "Git blob size could not be determined: $path"
        }

        $actualSizeText = ([string]$actualSizeOutput).Trim()

        $actualSize = [long]0

        $sizeParseSuccess = [long]::TryParse(
            $actualSizeText,
            [System.Globalization.NumberStyles]::None,
            [System.Globalization.CultureInfo]::InvariantCulture,
            [ref]$actualSize
        )

        if (-not $sizeParseSuccess) {
            throw "Invalid actual blob size: $path"
        }

        # Compare ls-tree size with cat-file size.

        if ($listedSize -ne $actualSize) {
            throw (
                "File size mismatch: {0} " +
                "(ls-tree={1}, cat-file={2})" -f
                $path,
                $listedSize,
                $actualSize
            )
        }

        $sizeBytes = $actualSize
    }
    else {

        # Gitlinks (submodules) do not have ordinary blob sizes.

        if ($sizeText -ne "-") {
            throw "Unexpected size for non-blob object: $path"
        }

        $sizeBytes = $null
    }

    # --------------------------------------------------------
    # 4.3 Add verified entry
    # --------------------------------------------------------

    $files += [ordered]@{
        path        = $path
        mode        = $mode
        object_type = $objectType
        blob_sha    = $blobSha
        size_bytes  = $sizeBytes
    }
}

# ------------------------------------------------------------
# 5. Validate collected entries
# ------------------------------------------------------------

Write-Host "Validating manifest entries..."

if ($files.Count -ne $seenPaths.Count) {
    throw "File count validation failed."
}

foreach ($file in $files) {

    if ($file.object_type -eq "blob") {

        if ($null -eq $file.size_bytes) {
            throw "Blob size is missing: $($file.path)"
        }

        if ([long]$file.size_bytes -lt 0) {
            throw "Invalid blob size: $($file.path)"
        }

        if ($file.blob_sha -notmatch '^(?:[0-9a-f]{40}|[0-9a-f]{64})$') {
            throw "Invalid blob SHA: $($file.path)"
        }
    }
}

# ------------------------------------------------------------
# 6. Create manifest
# ------------------------------------------------------------

$manifest = [ordered]@{
    schema_version    = "1.0"
    repository        = $repositoryName
    remote_url        = $remoteUrl
    source_branch     = $branch
    source_commit_sha = $commitSha
    source_tree_sha   = $treeSha
    generated_at_utc  = [DateTime]::UtcNow.ToString("o")
    file_count        = $files.Count
    files             = @($files)
}

# ------------------------------------------------------------
# 7. Serialize JSON
# ------------------------------------------------------------

$json = ConvertTo-Json -InputObject $manifest -Depth 10

if ([string]::IsNullOrWhiteSpace($json)) {
    throw "Manifest JSON serialization failed."
}

# Verify serialized JSON can be parsed.

$validation = ConvertFrom-Json -InputObject $json

if ($validation.file_count -ne $files.Count) {
    throw "Serialized manifest file count mismatch."
}

if ($validation.files.Count -ne $files.Count) {
    throw "Serialized manifest entries mismatch."
}


# ------------------------------------------------------------
# 8. Write manifest atomically
# ------------------------------------------------------------

$outputDirectory = Join-Path $repoRoot ".chatgpt"

$outputPath = Join-Path $outputDirectory "repository-manifest.json"

if (-not (Test-Path $outputDirectory)) {
    New-Item -ItemType Directory -Path $outputDirectory -Force |
        Out-Null
}

$utf8NoBom = New-Object System.Text.UTF8Encoding($false)

$tempPath = Join-Path $outputDirectory (
    ".repository-manifest.{0}.tmp" -f
    [Guid]::NewGuid().ToString("N")
)

$backupPath = Join-Path $outputDirectory (
    ".repository-manifest.{0}.bak" -f
    [Guid]::NewGuid().ToString("N")
)

try {

    # Write to a temporary file first.

    [System.IO.File]::WriteAllText(
        $tempPath,
        $json + [Environment]::NewLine,
        $utf8NoBom
    )

    if (-not [System.IO.File]::Exists($tempPath)) {
        throw "Temporary manifest file was not created."
    }

    # Verify the temporary file is valid JSON.

    $writtenJson = [System.IO.File]::ReadAllText(
        $tempPath,
        [System.Text.Encoding]::UTF8
    )

    $writtenManifest = ConvertFrom-Json -InputObject $writtenJson

    if ($writtenManifest.file_count -ne $files.Count) {
        throw "Written manifest file count mismatch."
[CmdletBinding()]
param(
    # Commit to analyze. Defaults to the current HEAD.
    [string]$Commit = "HEAD"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

# ------------------------------------------------------------
# 1. Locate Git repository root
# ------------------------------------------------------------

$repoRootOutput = & git -C $PSScriptRoot rev-parse --show-toplevel 2>&1

if ($LASTEXITCODE -ne 0) {
    throw "Git repository root could not be determined."
}

$repoRoot = ([string]$repoRootOutput).Trim()

if (-not $repoRoot) {
    throw "Git repository root is empty."
}

Write-Host "Repository: $repoRoot"

# ------------------------------------------------------------
# 2. Resolve target commit
# ------------------------------------------------------------

$commitOutput = & git -C $repoRoot rev-parse --verify "$Commit^{commit}" 2>&1

if ($LASTEXITCODE -ne 0) {
    throw "Invalid commit: $Commit"
}

$commitSha = ([string]$commitOutput).Trim()

# Get tree SHA.
$treeOutput = & git -C $repoRoot rev-parse "$commitSha^{tree}" 2>&1

if ($LASTEXITCODE -ne 0) {
    throw "Git tree SHA could not be determined."
}

$treeSha = ([string]$treeOutput).Trim()

# ------------------------------------------------------------
# 3. Get repository metadata
# ------------------------------------------------------------

$branch = ""

$branchOutput = & git -C $repoRoot symbolic-ref --quiet --short HEAD 2>$null

if ($LASTEXITCODE -eq 0) {
    $branch = ([string]$branchOutput).Trim()
}

$remoteUrl = ""

$remoteOutput = & git -C $repoRoot remote get-url origin 2>$null

if ($LASTEXITCODE -eq 0) {
    $remoteUrl = ([string]$remoteOutput).Trim()
}

$repositoryName = Split-Path $repoRoot -Leaf

# ------------------------------------------------------------
# 4. Get recursively tracked files from target commit
# ------------------------------------------------------------

Write-Host "Reading Git tree..."

$treeLines = @(
    & git -C $repoRoot `
        -c core.quotePath=false `
        ls-tree -r -l --full-tree $commitSha 2>&1
)

if ($LASTEXITCODE -ne 0) {
    throw "Git tree listing failed."
}

$files = @()

foreach ($line in $treeLines) {

    $line = [string]$line

    # Format:
    # mode type object_sha size<TAB>path

    $tabIndex = $line.IndexOf("`t")

    if ($tabIndex -lt 0) {
        continue
    }

    $metadata = $line.Substring(0, $tabIndex)
    $path = $line.Substring($tabIndex + 1)

    # Normalize whitespace before splitting.
    # Git may pad the size field with multiple spaces.
    $parts = $metadata.Trim() -split '\s+'

    if ($parts.Count -lt 4) {
        throw "Unexpected Git tree entry: $line"
    }

    $mode = $parts[0]
    $objectType = $parts[1]
    $blobSha = $parts[2]
    $sizeText = $parts[3]

    # Exclude the manifest itself to avoid self-reference.
    if ($path -eq ".chatgpt/repository-manifest.json") {
        continue
    }

    # Validate object metadata.
    if ($mode -notmatch '^[0-7]{6}$') {
        throw "Invalid Git file mode: $line"
    }

    if ($objectType -notin @("blob", "commit")) {
        throw "Unexpected Git object type: $line"
    }

    if ($blobSha -notmatch '^[0-9a-f]{40}$') {
        throw "Invalid Git object SHA: $line"
    }

    # Gitlinks do not have a regular file size.
    $sizeBytes = $null

    if ($sizeText -ne "-") {

        $parsedSize = 0L

        if (-not [long]::TryParse(
            $sizeText,
            [ref]$parsedSize
        )) {
            throw "Invalid file size: $line"
        }

        if ($parsedSize -lt 0) {
            throw "Negative file size: $line"
        }

        $sizeBytes = $parsedSize
    }

    $files += [ordered]@{
        path        = $path
        mode        = $mode
        object_type = $objectType
        blob_sha    = $blobSha
        size_bytes  = $sizeBytes
    }
}

# ------------------------------------------------------------
# 5. Create manifest
# ------------------------------------------------------------

$manifest = [ordered]@{
    schema_version    = "1.0"
    repository        = $repositoryName
    remote_url        = $remoteUrl
    source_branch     = $branch
    source_commit_sha = $commitSha
    source_tree_sha   = $treeSha
    generated_at_utc  = [DateTime]::UtcNow.ToString("o")
    file_count        = $files.Count
    files             = @($files)
}

# ------------------------------------------------------------
# 6. Write JSON
# ------------------------------------------------------------

$outputDirectory = Join-Path $repoRoot ".chatgpt"

$outputPath = Join-Path $outputDirectory "repository-manifest.json"

if (-not (Test-Path $outputDirectory)) {
    New-Item -ItemType Directory -Path $outputDirectory -Force |
        Out-Null
}

$json = ConvertTo-Json -InputObject $manifest -Depth 10

$utf8NoBom = New-Object System.Text.UTF8Encoding($false)

[System.IO.File]::WriteAllText(
    $outputPath,
    $json + [Environment]::NewLine,
    $utf8NoBom
)

# ------------------------------------------------------------
# 7. Report
# ------------------------------------------------------------

Write-Host ""
Write-Host "Repository manifest generated successfully."
Write-Host "Repository : $repositoryName"
Write-Host "Branch     : $branch"
Write-Host "Commit SHA : $commitSha"
Write-Host "Tree SHA   : $treeSha"
Write-Host "File count : $($files.Count)"
Write-Host "Output     : $outputPath"
Write-Host ""

    }

    if ($writtenManifest.files.Count -ne $files.Count) {
        throw "Written manifest entries mismatch."
    }

    # Replace existing manifest with a backup.

    if ([System.IO.File]::Exists($outputPath)) {

        [System.IO.File]::Replace(
            $tempPath,
            $outputPath,
            $backupPath
        )

        # Remove backup only after successful replacement.

        if ([System.IO.File]::Exists($backupPath)) {
            [System.IO.File]::Delete($backupPath)
        }
    }
    else {

        [System.IO.File]::Move(
            $tempPath,
            $outputPath
        )
    }
}
finally {

    # Remove temporary files.

    if ([System.IO.File]::Exists($tempPath)) {
        [System.IO.File]::Delete($tempPath)
    }

    # Remove backup files only when the new manifest exists.

    if (
        [System.IO.File]::Exists($backupPath) -and
        [System.IO.File]::Exists($outputPath)
    ) {
        [System.IO.File]::Delete($backupPath)
    }
}

# ------------------------------------------------------------
# 9. Report
# ------------------------------------------------------------

Write-Host ""
Write-Host "Repository manifest generated successfully."
Write-Host "Repository : $repositoryName"
Write-Host "Branch     : $branch"
Write-Host "Commit SHA : $commitSha"
Write-Host "Tree SHA   : $treeSha"
Write-Host "File count : $($files.Count)"
Write-Host "Size check : PASSED"
Write-Host "Output     : $outputPath"
Write-Host ""
