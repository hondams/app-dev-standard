# ============================================================
# Apply ChatGPT Patch
#
# PowerShell 5.1+
#
# Patch:
#   .chatgpt/patches/update.patch
#
# Encoding:
#   UTF-8 without BOM
#
# Line endings:
#   LF
#
# Git index:
#   Never modified
# ============================================================

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ------------------------------------------------------------
# Paths
# ------------------------------------------------------------

$RepoRoot = [System.IO.Path]::GetFullPath(
    (Join-Path $PSScriptRoot '..')
)

$PatchDir = Join-Path $RepoRoot '.chatgpt\patches'
$PatchPath = Join-Path $PatchDir 'update.patch'

$Utf8NoBom = [System.Text.UTF8Encoding]::new($false, $true)

# ------------------------------------------------------------
# Output
# ------------------------------------------------------------

function Write-Info {
    param([string]$Message)
    Write-Host "[INFO] $Message" -ForegroundColor Cyan
}

function Write-Check {
    param([string]$Message)
    Write-Host "[CHECK] $Message"
}

function Write-Warn {
    param([string]$Message)
    Write-Host "[WARN] $Message" -ForegroundColor Yellow
}

function Write-ErrorMessage {
    param([string]$Message)
    Write-Host "[ERROR] $Message" -ForegroundColor Red
}

# ------------------------------------------------------------
# Git command
# ------------------------------------------------------------

function Invoke-Git {
    param(
        [Parameter(Mandatory = $true)]
        [string[]]$Arguments
    )

    $output = & git -C $RepoRoot @Arguments 2>&1
    $exitCode = $LASTEXITCODE

    foreach ($line in $output) {
        Write-Host $line
    }

    if ($exitCode -ne 0) {
        throw "Git command failed: git $($Arguments -join ' ')"
    }
}

# ------------------------------------------------------------
# Check Git working tree and index
# ------------------------------------------------------------

function Test-GitClean {

    Write-Check 'Checking staged changes...'

    & git -C $RepoRoot diff --cached --quiet
    $exitCode = $LASTEXITCODE

    if ($exitCode -eq 1) {
        throw 'Staged changes were found. Commit or resolve them first.'
    }

    if ($exitCode -ne 0) {
        throw 'Failed to inspect the Git index.'
    }

    Write-Check 'Checking tracked working-tree changes...'

    & git -C $RepoRoot diff --quiet
    $exitCode = $LASTEXITCODE

    if ($exitCode -eq 1) {
        throw 'Uncommitted tracked changes were found. Commit or resolve them first.'
    }

    if ($exitCode -ne 0) {
        throw 'Failed to inspect the working tree.'
    }

    Write-Check 'Checking unresolved merge entries...'

    $unmerged = & git -C $RepoRoot ls-files --unmerged 2>&1
    $exitCode = $LASTEXITCODE

    if ($exitCode -ne 0) {
        throw 'Failed to inspect unresolved merge entries.'
    }

    if (@($unmerged).Count -gt 0) {
        throw 'Unmerged Git index entries were found.'
    }

    Write-Info 'Git working tree and index are clean.'
}

# ------------------------------------------------------------
# Normalize patch encoding and line endings
# ------------------------------------------------------------

function Normalize-PatchFile {

    Write-Check 'Reading patch bytes...'

    $bytes = [System.IO.File]::ReadAllBytes($PatchPath)

    if ($bytes.Length -eq 0) {
        throw 'Patch file is empty.'
    }

    $encodingName = 'UTF-8'
    $offset = 0
    $decoder = $Utf8NoBom

    # Detect UTF-32 before UTF-16.
    if (
        $bytes.Length -ge 4 -and
        (
            (
                $bytes[0] -eq 0xFF -and
                $bytes[1] -eq 0xFE -and
                $bytes[2] -eq 0x00 -and
                $bytes[3] -eq 0x00
            ) -or
            (
                $bytes[0] -eq 0x00 -and
                $bytes[1] -eq 0x00 -and
                $bytes[2] -eq 0xFE -and
                $bytes[3] -eq 0xFF
            )
        )
    ) {
        throw 'UTF-32 encoding is not supported.'
    }

    # UTF-8 BOM
    if (
        $bytes.Length -ge 3 -and
        $bytes[0] -eq 0xEF -and
        $bytes[1] -eq 0xBB -and
        $bytes[2] -eq 0xBF
    ) {
        $encodingName = 'UTF-8 with BOM'
        $offset = 3
    }

    # UTF-16 LE BOM
    elseif (
        $bytes.Length -ge 2 -and
        $bytes[0] -eq 0xFF -and
        $bytes[1] -eq 0xFE
    ) {
        $encodingName = 'UTF-16 LE'
        $offset = 2
        $decoder = [System.Text.UnicodeEncoding]::new(
            $false, $false, $true
        )
    }

    # UTF-16 BE BOM
    elseif (
        $bytes.Length -ge 2 -and
        $bytes[0] -eq 0xFE -and
        $bytes[1] -eq 0xFF
    ) {
        $encodingName = 'UTF-16 BE'
        $offset = 2
        $decoder = [System.Text.UnicodeEncoding]::new(
            $true, $false, $true
        )
    }

    Write-Info "Detected encoding: $encodingName"

    # Decode strictly.
    try {
        $content = $decoder.GetString(
            $bytes,
            $offset,
            $bytes.Length - $offset
        )
    }
    catch {
        throw "Invalid text encoding: $($_.Exception.Message)"
    }

    # Reject NUL characters.
    if ($content.IndexOf([char]0) -ge 0) {
        throw 'NUL characters were found in the patch.'
    }

    # Normalize CRLF and CR to LF.
    $content = $content.Replace("`r`n", "`n")
    $content = $content.Replace("`r", "`n")

    # Remove a single enclosing Markdown code fence.
    $fencePattern = '\A```(?:diff)?\n([\s\S]*?)\n```\n?\z'

    $fenceMatch = [regex]::Match(
        $content,
        $fencePattern
    )

    if ($fenceMatch.Success) {
        $content = $fenceMatch.Groups[1].Value + "`n"
        Write-Info 'Removed enclosing Markdown code fences.'
    }

    # Require a Git diff header.
    if (-not $content.StartsWith(
        'diff --git ',
        [System.StringComparison]::Ordinal
    )) {
        throw 'Invalid patch header. Expected diff --git.'
    }

    if ($content -notmatch '(?m)^diff --git a/.+ b/.+$') {
        throw 'Invalid Git diff file header.'
    }

    # Ensure the final line ends with LF.
    if (-not $content.EndsWith("`n")) {
        $content += "`n"
    }

    # Encode as UTF-8 without BOM.
    $normalizedBytes = $Utf8NoBom.GetBytes($content)

    $originalBase64 = [Convert]::ToBase64String($bytes)
    $normalizedBase64 = [Convert]::ToBase64String($normalizedBytes)

    $changed = $originalBase64 -ne $normalizedBase64

    if ($changed) {

        $tempPath = Join-Path $PatchDir (
            'update.patch.' +
            [guid]::NewGuid().ToString('N') +
            '.tmp'
        )

        try {
            [System.IO.File]::WriteAllBytes(
                $tempPath,
                $normalizedBytes
            )

            Move-Item -LiteralPath $tempPath `
                -Destination $PatchPath -Force
        }
        finally {
            if (Test-Path -LiteralPath $tempPath) {
                Remove-Item -LiteralPath $tempPath -Force
            }
        }

        Write-Info 'Patch encoding and line endings normalized.'
    }
    else {
        Write-Info 'Patch encoding and line endings are already normalized.'
    }

    Write-Info 'Final format: UTF-8 without BOM / LF'
}

# ------------------------------------------------------------
# Main
# ------------------------------------------------------------

try {

    Write-Info "Repository: $RepoRoot"
    Write-Info "Patch: $PatchPath"

    # Check Git command.
    if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
        throw 'Git command was not found.'
    }

    # Check repository.
    Write-Check 'Checking Git repository...'

    $rootOutput = & git -C $RepoRoot rev-parse --show-toplevel 2>&1
    $exitCode = $LASTEXITCODE

    if ($exitCode -ne 0) {
        throw 'The repository root could not be determined.'
    }

    $gitRoot = [System.IO.Path]::GetFullPath(
        ([string]($rootOutput | Select-Object -First 1)).Trim()
    )

    if (-not [string]::Equals(
        $gitRoot.TrimEnd('\'),
        $RepoRoot.TrimEnd('\'),
        [System.StringComparison]::OrdinalIgnoreCase
    )) {
        throw 'Unexpected repository root.'
    }

    # Check patch directory.
    if (-not (Test-Path -LiteralPath $PatchDir -PathType Container)) {
        throw 'Patch directory does not exist.'
    }

    # Use update.patch only.
    $otherPatches = @(
        Get-ChildItem -LiteralPath $PatchDir -File |
        Where-Object {
            $_.Extension -in '.patch', '.diff' -and
            $_.Name -ne 'update.patch'
        }
    )

    if ($otherPatches.Count -gt 0) {
        throw 'Only update.patch is supported. Other patch files were found.'
    }

    if (-not (Test-Path -LiteralPath $PatchPath -PathType Leaf)) {
        throw 'update.patch was not found.'
    }

    # Require a clean tracked working tree and index.
    Test-GitClean

    # Normalize patch.
    Normalize-PatchFile

    # Git patch check.
    Write-Check 'Checking patch applicability...'

    Invoke-Git -Arguments @(
        'apply',
        '--check',
        '--verbose',
        $PatchPath
    )

    Write-Info 'Git patch check passed.'

    # Display summary.
    Write-Check 'Patch summary...'

    Invoke-Git -Arguments @(
        'apply',
        '--stat',
        $PatchPath
    )

    Write-Host ''

    # Confirm application.
    $answer = Read-Host 'Apply this patch? [Y/N]'

    if ($answer -notmatch '^(Y|YES)$') {
        Write-Info 'Cancelled by user.'
        exit 0
    }

    # Apply to working tree only.
    Write-Check 'Applying patch...'

    Invoke-Git -Arguments @(
        'apply',
        $PatchPath
    )

    Write-Info 'Patch applied successfully.'

    # Check whitespace errors.
    Write-Check 'Checking resulting diff...'

    & git -C $RepoRoot diff --check
    $exitCode = $LASTEXITCODE

    if ($exitCode -ne 0) {
        Write-Warn 'Whitespace errors were found. Review git diff --check.'
    }
    else {
        Write-Info 'Whitespace check passed.'
    }

    # Display final status.
    Write-Host ''
    Write-Check 'Git status...'

    Invoke-Git -Arguments @(
        'status',
        '--short'
    )

    Write-Host ''
    Write-Check 'Git diff summary...'

    Invoke-Git -Arguments @(
        'diff',
        '--stat'
    )

    Write-Host ''
    Write-Info 'Patch processing completed.'
    Write-Info 'Git index was not modified.'

    exit 0
}
catch {

    Write-Host ''
    Write-ErrorMessage $_.Exception.Message

    Write-Host ''
    Write-Host 'Patch application stopped.'
    Write-Host 'Inspect the working tree with:'
    Write-Host '  git status'
    Write-Host '  git diff'

    exit 1
}