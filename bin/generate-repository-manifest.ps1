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

$gitObjectHashAlgorithm = if ($commitSha.Length -eq 40) {
    "SHA-1"
}
else {
    "SHA-256"
}

# ------------------------------------------------------------
# 4. Read exact Git Blob bytes and calculate hashes
# ------------------------------------------------------------

function Get-GitBlobMetadata {

    param(
        [Parameter(Mandatory = $true)]
        [string]$RepositoryRoot,

        [Parameter(Mandatory = $true)]
        [string]$BlobSha
    )

    $tempPath = [System.IO.Path]::GetTempFileName()
    $process = $null
    $outputStream = $null
    $inputStream = $null
    $sha256 = $null

    try {

        # Read Git Blob directly as binary data.
        # Do not convert stdout into a PowerShell string.

        $startInfo = New-Object System.Diagnostics.ProcessStartInfo

        $startInfo.FileName = "git"
        $startInfo.Arguments = (
            '-C "' + $RepositoryRoot + '" cat-file blob ' + $BlobSha
        )

        $startInfo.UseShellExecute = $false
        $startInfo.CreateNoWindow = $true
        $startInfo.RedirectStandardOutput = $true
        $startInfo.RedirectStandardError = $true

        $process = New-Object System.Diagnostics.Process
        $process.StartInfo = $startInfo

        if (-not $process.Start()) {
            throw "Git Blob read process could not be started: $BlobSha"
        }

        # Read stderr asynchronously to prevent pipe deadlocks.

        $stderrTask = $process.StandardError.ReadToEndAsync()

        # Preserve the exact bytes written by Git.

        $outputStream = [System.IO.File]::Open(
            $tempPath,
            [System.IO.FileMode]::Create,
            [System.IO.FileAccess]::Write,
            [System.IO.FileShare]::None
        )

        $process.StandardOutput.BaseStream.CopyTo($outputStream)

        $outputStream.Flush()
        $outputStream.Dispose()
        $outputStream = $null

        $process.WaitForExit()

        $stderr = $stderrTask.GetAwaiter().GetResult()

        if ($process.ExitCode -ne 0) {
            throw (
                "Git Blob read failed: {0} {1}" -f
                $BlobSha,
                $stderr
            )
        }

        # Calculate SHA-256 directly from the exact bytes.

        $inputStream = [System.IO.File]::OpenRead($tempPath)

        $actualSize = $inputStream.Length

        $sha256 = [System.Security.Cryptography.SHA256]::Create()

        $hashBytes = $sha256.ComputeHash($inputStream)

        $contentSha256 = (
            [System.BitConverter]::ToString($hashBytes)
        ).Replace("-", "").ToLowerInvariant()

        $inputStream.Dispose()
        $inputStream = $null

        $sha256.Dispose()
        $sha256 = $null

        # Independently calculate the Git Blob object hash.
        # --no-filters prevents working-tree filters from changing bytes.

        $computedBlobOutput = & git -C $RepositoryRoot `
            hash-object --no-filters -- $tempPath 2>&1

        if ($LASTEXITCODE -ne 0) {
            throw "Git Blob hash calculation failed: $BlobSha"
        }

        $computedBlobSha = ([string]$computedBlobOutput).Trim()

        if ($computedBlobSha -notmatch '^(?:[0-9a-f]{40}|[0-9a-f]{64})$') {
            throw "Invalid calculated Git Blob SHA: $BlobSha"
        }

        if ($computedBlobSha -ne $BlobSha) {
            throw (
                "Git Blob SHA mismatch: expected={0}, actual={1}" -f
                $BlobSha,
                $computedBlobSha
            )
        }

        return [PSCustomObject]@{
            blob_sha       = $computedBlobSha
            content_sha256 = $contentSha256
            size_bytes     = [long]$actualSize
        }
    }
    finally {

        if ($null -ne $outputStream) {
            $outputStream.Dispose()
        }

        if ($null -ne $inputStream) {
            $inputStream.Dispose()
        }

        if ($null -ne $sha256) {
            $sha256.Dispose()
        }

        if ($null -ne $process) {
            $process.Dispose()
        }

        if ([System.IO.File]::Exists($tempPath)) {
            [System.IO.File]::Delete($tempPath)
        }
    }
}

# ------------------------------------------------------------
# 5. Get recursively tracked files from target commit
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

$files = New-Object 'System.Collections.Generic.List[object]'
$seenPaths = New-Object 'System.Collections.Generic.List[string]'

foreach ($line in $treeLines) {

    $line = [string]$line

    # Expected format:
    # mode type object_sha size<TAB>path
    #
    # Newline-containing paths are not supported by this
    # line-oriented parser. Unsupported entries cause failure.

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
    $contentSha256 = $null

    # --------------------------------------------------------
    # 5.1 Verify Git object type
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
    # 5.2 Verify exact Blob bytes, SHA and size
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

        $metadata = Get-GitBlobMetadata `
            -RepositoryRoot $repoRoot `
            -BlobSha $blobSha

        if ($listedSize -ne $metadata.size_bytes) {
            throw (
                "File size mismatch: {0} (ls-tree={1}, actual={2})" -f
                $path,
                $listedSize,
                $metadata.size_bytes
            )
        }

        $sizeBytes = $metadata.size_bytes
        $contentSha256 = $metadata.content_sha256
    }
    else {

        # Gitlinks (submodules) do not have ordinary blob sizes.

        if ($sizeText -ne "-") {
            throw "Unexpected size for non-blob object: $path"
        }

        $sizeBytes = $null
        $contentSha256 = $null
    }

    # --------------------------------------------------------
    # 5.3 Add verified entry
    # --------------------------------------------------------

    $files.Add(
        [ordered]@{
            path           = $path
            mode           = $mode
            object_type    = $objectType
            blob_sha       = $blobSha
            content_sha256 = $contentSha256
            size_bytes     = $sizeBytes
        }
    )
}

# ------------------------------------------------------------
# 6. Validate collected entries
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
            throw "Invalid Blob SHA: $($file.path)"
        }

        if ($file.content_sha256 -notmatch '^[0-9a-f]{64}$') {
            throw "Invalid content SHA-256: $($file.path)"
        }
    }
    else {

        if ($null -ne $file.size_bytes) {
            throw "Unexpected size for non-Blob object: $($file.path)"
        }

        if ($null -ne $file.content_sha256) {
            throw "Unexpected content SHA-256: $($file.path)"
        }
    }
}

# ------------------------------------------------------------
# 7. Create manifest
# ------------------------------------------------------------

$manifest = [ordered]@{
    schema_version              = "1.0"
    repository                  = $repositoryName
    remote_url                  = $remoteUrl
    source_branch               = $branch
    source_commit_sha           = $commitSha
    source_tree_sha             = $treeSha
    generated_at_utc            = [DateTime]::UtcNow.ToString("o")
    git_object_hash_algorithm   = $gitObjectHashAlgorithm
    content_hash_algorithm      = "SHA-256"
    file_count                  = $files.Count
    files                       = @($files.ToArray())
}

# ------------------------------------------------------------
# 8. Serialize JSON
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

if ($validation.content_hash_algorithm -ne "SHA-256") {
    throw "Serialized content hash algorithm mismatch."
}

# ------------------------------------------------------------
# 9. Write manifest atomically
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

    # Write UTF-8 without BOM.

    [System.IO.File]::WriteAllText(
        $tempPath,
        $json + [Environment]::NewLine,
        $utf8NoBom
    )

    if (-not [System.IO.File]::Exists($tempPath)) {
        throw "Temporary manifest file was not created."
    }

    # Verify the actual written file.

    $writtenJson = [System.IO.File]::ReadAllText(
        $tempPath,
        [System.Text.Encoding]::UTF8
    )

    $writtenManifest = ConvertFrom-Json -InputObject $writtenJson

    if ($writtenManifest.file_count -ne $files.Count) {
        throw "Written manifest file count mismatch."
    }

    if ($writtenManifest.files.Count -ne $files.Count) {
        throw "Written manifest entries mismatch."
    }

    # Verify the serialized SHA-256 fields.

    foreach ($writtenFile in $writtenManifest.files) {

        if ($writtenFile.object_type -eq "blob") {

            if ($writtenFile.content_sha256 -notmatch '^[0-9a-f]{64}$') {
                throw "Written content SHA-256 is invalid: $($writtenFile.path)"
            }

            if ($null -eq $writtenFile.size_bytes) {
                throw "Written file size is missing: $($writtenFile.path)"
            }
        }
    }

    # Replace existing manifest with a backup.

    if ([System.IO.File]::Exists($outputPath)) {

        [System.IO.File]::Replace(
            $tempPath,
            $outputPath,
            $backupPath
        )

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

    # Remove backup only when the new manifest exists.

    if (
        [System.IO.File]::Exists($backupPath) -and
        [System.IO.File]::Exists($outputPath)
    ) {
        [System.IO.File]::Delete($backupPath)
    }
}

# ------------------------------------------------------------
# 10. Report
# ------------------------------------------------------------

Write-Host ""
Write-Host "Repository manifest generated successfully."
Write-Host "Repository          : $repositoryName"
Write-Host "Branch              : $branch"
Write-Host "Commit SHA          : $commitSha"
Write-Host "Tree SHA            : $treeSha"
Write-Host "Git hash algorithm  : $gitObjectHashAlgorithm"
Write-Host "Content hash        : SHA-256"
Write-Host "File count          : $($files.Count)"
Write-Host "Blob SHA check      : PASSED"
Write-Host "Content SHA check   : PASSED"
Write-Host "Size check          : PASSED"
Write-Host "Output              : $outputPath"
Write-Host ""