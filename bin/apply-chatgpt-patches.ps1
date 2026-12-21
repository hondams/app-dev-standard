# ============================================================
# Apply ChatGPT Patch
#
# PowerShell 5.1+
#
# Patch:
#   .chatgpt/patches/update.patch
#
# Failure report:
#   .chatgpt/patches/apply-failure-report.txt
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
# Paths and diagnostic state
# ------------------------------------------------------------

$RepoRoot = [System.IO.Path]::GetFullPath(
    (Join-Path $PSScriptRoot '..')
)

$PatchDir = Join-Path $RepoRoot '.chatgpt\patches'
$PatchPath = Join-Path $PatchDir 'update.patch'
$ReportPath = Join-Path $PatchDir 'apply-failure-report.txt'

$Utf8NoBom = [System.Text.UTF8Encoding]::new($false, $true)

$Stage = 'Initialization'
$ApplyStarted = $false
$ApplyCompleted = $false

$OriginalPatchBytes = $null
$OriginalPatchBase64 = $null
$OriginalPatchText = $null

$LastGitCommand = ''
$LastGitOutput = @()
$LastGitExitCode = $null

$GitLog = [System.Collections.Generic.List[string]]::new()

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

    $command = 'git ' + ($Arguments -join ' ')
    $script:LastGitCommand = $command

    $output = @(
        & git -C $RepoRoot @Arguments 2>&1 |
        ForEach-Object { [string]$_ }
    )

    $exitCode = $LASTEXITCODE

    $script:LastGitOutput = $output
    $script:LastGitExitCode = $exitCode

    $entry = @(
        "COMMAND: $command"
        "EXIT CODE: $exitCode"
        "OUTPUT:"
        $output
    ) -join "`r`n"

    $script:GitLog.Add($entry)

    foreach ($line in $output) {
        Write-Host $line
    }

    if ($exitCode -ne 0) {
        throw "Git command failed: $command (exit code: $exitCode)"
    }

    return $output
}

# ------------------------------------------------------------
# Capture original patch before normalization
# ------------------------------------------------------------

function Capture-OriginalPatch {

    $script:Stage = 'Capture original patch'

    if (-not (Test-Path -LiteralPath $PatchPath -PathType Leaf)) {
        return
    }

    $script:OriginalPatchBytes = [System.IO.File]::ReadAllBytes(
        $PatchPath
    )

    $script:OriginalPatchBase64 = [Convert]::ToBase64String(
        $script:OriginalPatchBytes
    )

    try {
        $script:OriginalPatchText = [System.Text.Encoding]::UTF8.GetString(
            $script:OriginalPatchBytes
        )
    }
    catch {
        $script:OriginalPatchText = '[Unable to decode original patch as UTF-8]'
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
        throw 'Staged changes were found.'
    }

    if ($exitCode -ne 0) {
        throw 'Failed to inspect the Git index.'
    }

    Write-Check 'Checking tracked working-tree changes...'

    & git -C $RepoRoot diff --quiet
    $exitCode = $LASTEXITCODE

    if ($exitCode -eq 1) {
        throw 'Uncommitted tracked changes were found.'
    }

    if ($exitCode -ne 0) {
        throw 'Failed to inspect the working tree.'
    }

    Write-Check 'Checking unresolved merge entries...'

    $unmerged = @(
        & git -C $RepoRoot ls-files --unmerged 2>&1
    )

    $exitCode = $LASTEXITCODE

    if ($exitCode -ne 0) {
        throw 'Failed to inspect unresolved merge entries.'
    }

    if ($unmerged.Count -gt 0) {
        throw 'Unmerged Git index entries were found.'
    }

    Write-Info 'Git working tree and index are clean.'
}

# ------------------------------------------------------------
# Normalize patch encoding and line endings
# ------------------------------------------------------------

function Normalize-PatchFile {

    $script:Stage = 'Normalize patch'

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

    # UTF-16 LE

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

    # UTF-16 BE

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

    if ($content.IndexOf([char]0) -ge 0) {
        throw 'NUL characters were found in the patch.'
    }

    $content = $content.Replace("`r`n", "`n")
    $content = $content.Replace("`r", "`n")

    # Remove one enclosing Markdown code fence.

    $fencePattern = '\A```(?:diff)?\n([\s\S]*?)\n```\n?\z'

    $fenceMatch = [regex]::Match(
        $content,
        $fencePattern
    )

    if ($fenceMatch.Success) {
        $content = $fenceMatch.Groups[1].Value + "`n"
        Write-Info 'Removed enclosing Markdown code fences.'
    }

    if (-not $content.StartsWith(
        'diff --git ',
        [System.StringComparison]::Ordinal
    )) {
        throw 'Invalid patch header. Expected diff --git.'
    }

    if ($content -notmatch '(?m)^diff --git a/.+ b/.+$') {
        throw 'Invalid Git diff file header.'
    }

    if (-not $content.EndsWith("`n")) {
        $content += "`n"
    }

    $normalizedBytes = $Utf8NoBom.GetBytes($content)

    $originalBase64 = [Convert]::ToBase64String($bytes)
    $normalizedBase64 = [Convert]::ToBase64String($normalizedBytes)

    if ($originalBase64 -ne $normalizedBase64) {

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
        Write-Info 'Patch is already normalized.'
    }

    Write-Info 'Final format: UTF-8 without BOM / LF'
}

# ------------------------------------------------------------
# Diagnostic collection
# ------------------------------------------------------------

function Get-DiagnosticCommand {
    param(
        [string[]]$Arguments
    )

    try {
        $output = @(
            & git -C $RepoRoot @Arguments 2>&1 |
            ForEach-Object { [string]$_ }
        )

        $code = $LASTEXITCODE

        return @(
            "COMMAND: git $($Arguments -join ' ')"
            "EXIT CODE: $code"
            $output
        ) -join "`r`n"
    }
    catch {
        return "Diagnostic command failed: $($_.Exception.Message)"
    }
}

function Write-FailureReport {
    param(
        [System.Management.Automation.ErrorRecord]$ErrorRecord
    )

    $script:Stage = 'Create failure report'

    $lines = [System.Collections.Generic.List[string]]::new()

    $lines.Add('CHATGPT PATCH APPLICATION FAILURE REPORT')
    $lines.Add('============================================================')
    $lines.Add('')
    $lines.Add("Report generated local: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss.fff zzz')")
    $lines.Add("Report generated UTC: $([DateTime]::UtcNow.ToString('o'))")
    $lines.Add('')
    $lines.Add('--- FAILURE ---')
    $lines.Add("Stage: $Stage")
    $lines.Add("Error: $($ErrorRecord.Exception.Message)")
    $lines.Add("Error type: $($ErrorRecord.Exception.GetType().FullName)")
    $lines.Add("Fully qualified error: $($ErrorRecord.FullyQualifiedErrorId)")
    $lines.Add("Category: $($ErrorRecord.CategoryInfo)")
    $lines.Add('')
    $lines.Add('--- EXCEPTION DETAILS ---')
    $lines.Add($ErrorRecord.ToString())
    $lines.Add('')
    $lines.Add('--- EXECUTION STATE ---')
    $lines.Add("Apply started: $ApplyStarted")
    $lines.Add("Apply completed: $ApplyCompleted")
    $lines.Add("Last Git command: $LastGitCommand")
    $lines.Add("Last Git exit code: $LastGitExitCode")
    $lines.Add('')
    $lines.Add('--- ENVIRONMENT ---')
    $lines.Add("Computer: $env:COMPUTERNAME")
    $lines.Add("User: $env:USERNAME")
    $lines.Add("OS: $([Environment]::OSVersion.VersionString)")
    $lines.Add("PowerShell: $($PSVersionTable.PSVersion)")
    $lines.Add("PowerShell edition: $($PSVersionTable.PSEdition)")
    $lines.Add("Process architecture: $([Environment]::Is64BitProcess)")
    $lines.Add("Repo root: $RepoRoot")
    $lines.Add("Patch path: $PatchPath")
    $lines.Add("Report path: $ReportPath")
    $lines.Add('')
    $lines.Add('--- GIT ENVIRONMENT ---')
    $lines.Add((Get-DiagnosticCommand @('--version')))
    $lines.Add('')
    $lines.Add('--- GIT REPOSITORY ---')
    $lines.Add((Get-DiagnosticCommand @('rev-parse', '--show-toplevel')))
    $lines.Add('')
    $lines.Add((Get-DiagnosticCommand @('rev-parse', '--abbrev-ref', 'HEAD')))
    $lines.Add('')
    $lines.Add((Get-DiagnosticCommand @('rev-parse', 'HEAD')))
    $lines.Add('')
    $lines.Add((Get-DiagnosticCommand @('status', '--porcelain=v2', '--branch')))
    $lines.Add('')
    $lines.Add('--- GIT INDEX ---')
    $lines.Add((Get-DiagnosticCommand @('diff', '--cached', '--stat')))
    $lines.Add('')
    $lines.Add('--- WORKING TREE DIFF ---')
    $lines.Add((Get-DiagnosticCommand @('diff', '--stat')))
    $lines.Add('')
    $lines.Add('--- RECORDED GIT COMMANDS ---')

    foreach ($entry in $GitLog) {
        $lines.Add($entry)
        $lines.Add('')
    }

    $lines.Add('--- PATCH FILE ---')

    if (Test-Path -LiteralPath $PatchPath -PathType Leaf) {

        $currentBytes = [System.IO.File]::ReadAllBytes($PatchPath)

        $lines.Add("Current size bytes: $($currentBytes.Length)")
        $lines.Add("Current SHA256: $([Convert]::ToHexString([System.Security.Cryptography.SHA256]::HashData($currentBytes)))")
        $lines.Add("Current file exists: True")
    }
    else {
        $lines.Add('Current file exists: False')
    }

    if ($null -ne $OriginalPatchBytes) {

        $sha = [System.Security.Cryptography.SHA256]::Create()

        try {
            $hash = [Convert]::ToHexString(
                $sha.ComputeHash($OriginalPatchBytes)
            )
        }
        finally {
            $sha.Dispose()
        }

        $lines.Add('')
        $lines.Add('Original patch size bytes: ' + $OriginalPatchBytes.Length)
        $lines.Add("Original patch SHA256: $hash")
        $lines.Add('')
        $lines.Add('--- ORIGINAL PATCH BASE64 ---')
        $lines.Add('The following Base64 contains the exact original patch bytes.')
        $lines.Add($OriginalPatchBase64)
        $lines.Add('')
        $lines.Add('--- ORIGINAL PATCH TEXT ---')
        $lines.Add($OriginalPatchText)
    }
    else {
        $lines.Add('Original patch bytes were not captured.')
    }

    $lines.Add('')
    $lines.Add('============================================================')
    $lines.Add('END OF FAILURE REPORT')
    $lines.Add('')
    $lines.Add('SECURITY NOTICE:')
    $lines.Add('This report may contain confidential source code or secrets.')
    $lines.Add('Review it before sharing it with another person or service.')

    try {
        $reportText = $lines -join "`n"

        [System.IO.File]::WriteAllText(
            $ReportPath,
            $reportText + "`n",
            $Utf8NoBom
        )

        Write-Info "Diagnostic report saved: $ReportPath"
    }
    catch {
        Write-ErrorMessage "Failed to write diagnostic report: $($_.Exception.Message)"
        Write-ErrorMessage 'The original error is displayed separately.'
    }
}

# ------------------------------------------------------------
# Main
# ------------------------------------------------------------

try {

    Write-Info "Repository: $RepoRoot"
    Write-Info "Patch: $PatchPath"

    $Stage = 'Check Git command'

    if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
        throw 'Git command was not found.'
    }

    $Stage = 'Check repository'

    Write-Check 'Checking Git repository...'

    $rootOutput = @(
        & git -C $RepoRoot rev-parse --show-toplevel 2>&1
    )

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

    $Stage = 'Check patch directory'

    if (-not (Test-Path -LiteralPath $PatchDir -PathType Container)) {
        throw 'Patch directory does not exist.'
    }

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

    Capture-OriginalPatch

    $Stage = 'Check Git working tree and index'

    Test-GitClean

    Normalize-PatchFile

    $Stage = 'Check patch applicability'

    Write-Check 'Checking patch applicability...'

    Invoke-Git -Arguments @(
        'apply',
        '--check',
        '--verbose',
        $PatchPath
    ) | Out-Null

    Write-Info 'Git patch check passed.'

    $Stage = 'Display patch summary'

    Write-Check 'Patch summary...'

    Invoke-Git -Arguments @(
        'apply',
        '--stat',
        $PatchPath
    ) | Out-Null

    Write-Host ''

    $Stage = 'Request user approval'

    $answer = Read-Host 'Apply this patch? [Y/N]'

    if ($answer -notmatch '^(Y|YES)$') {
        Write-Info 'Cancelled by user.'
        exit 0
    }

    $Stage = 'Apply patch'
    $ApplyStarted = $true

    Write-Check 'Applying patch...'

    Invoke-Git -Arguments @(
        'apply',
        $PatchPath
    ) | Out-Null

    $ApplyCompleted = $true

    Write-Info 'Patch applied successfully.'

    $Stage = 'Check resulting diff'

    Write-Check 'Checking resulting diff...'

    try {
        Invoke-Git -Arguments @(
            'diff',
            '--check'
        ) | Out-Null

        Write-Info 'Whitespace check passed.'
    }
    catch {
        Write-Warn 'Whitespace check failed. Review the diagnostic output.'
        throw
    }

    $Stage = 'Display final Git status'

    Write-Host ''
    Write-Check 'Git status...'

    Invoke-Git -Arguments @(
        'status',
        '--short'
    ) | Out-Null

    Write-Host ''
    Write-Check 'Git diff summary...'

    Invoke-Git -Arguments @(
        'diff',
        '--stat'
    ) | Out-Null

    Write-Host ''
    Write-Info 'Patch processing completed.'
    Write-Info 'Git index was not modified.'

    exit 0
}
catch {

    $originalError = $_

    Write-Host ''
    Write-ErrorMessage $originalError.Exception.Message

    Write-Host ''
    Write-Host 'Patch application stopped.'

    Write-FailureReport -ErrorRecord $originalError

    Write-Host ''
    Write-Host 'Diagnostic report:'
    Write-Host "  $ReportPath"

    Write-Host ''
    Write-Host 'Provide the diagnostic report in the next ChatGPT chat.'

    exit 1
}
