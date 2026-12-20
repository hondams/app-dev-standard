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

    $parts = $metadata -split ' '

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

    $sizeBytes = $null

    if ($sizeText -ne "-") {
        $sizeBytes = [long]$sizeText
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
