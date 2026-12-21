@echo off
setlocal EnableExtensions

rem ============================================================
rem Apply ChatGPT Patch using PowerShell.
rem
rem Patch:
rem   .chatgpt\patches\update.patch
rem
rem Failure report:
rem   .chatgpt\patches\apply-failure-report.txt
rem
rem Requirements:
rem   - Git for Windows
rem   - Windows PowerShell 5.1 or later
rem ============================================================

set "SCRIPT_DIR=%~dp0"
set "REPO_ROOT=%SCRIPT_DIR%.."
for %%I in ("%REPO_ROOT%") do set "REPO_ROOT=%%~fI"

set "PS_SCRIPT=%SCRIPT_DIR%apply-chatgpt-patches.ps1"
set "PATCH_DIR=%REPO_ROOT%\.chatgpt\patches"
set "REPORT=%PATCH_DIR%\apply-failure-report.txt"

echo.
echo ============================================================
echo  Apply ChatGPT Patch
echo ============================================================
echo.

if not exist "%PS_SCRIPT%" (
    set "FAILURE_REASON=PowerShell script not found."
    goto :FAIL
)

where powershell.exe >nul 2>&1
if errorlevel 1 (
    set "FAILURE_REASON=Windows PowerShell was not found."
    goto :FAIL
)

powershell.exe ^
    -NoLogo ^
    -NoProfile ^
    -ExecutionPolicy Bypass ^
    -File "%PS_SCRIPT%"

set "EXIT_CODE=%ERRORLEVEL%"

if not "%EXIT_CODE%"=="0" (
    set "FAILURE_REASON=PowerShell patch processing failed."
    goto :FAIL
)

echo.
echo [SUCCESS] Patch processing completed.
goto :END

:FAIL
if not defined EXIT_CODE set "EXIT_CODE=1"
if not "%EXIT_CODE%"=="0" set "EXIT_CODE=1"

echo.
echo [FAILED] %FAILURE_REASON%

if not exist "%PATCH_DIR%" mkdir "%PATCH_DIR%" >nul 2>&1

if not exist "%REPORT%" (
    > "%REPORT%" echo CHATGPT PATCH APPLICATION FAILURE
    >> "%REPORT%" echo.
    >> "%REPORT%" echo Failure time: %DATE% %TIME%
    >> "%REPORT%" echo Repository: %REPO_ROOT%
    >> "%REPORT%" echo Failure reason: %FAILURE_REASON%
    >> "%REPORT%" echo PowerShell script: %PS_SCRIPT%
    >> "%REPORT%" echo.
    >> "%REPORT%" echo Git status:
    git -C "%REPO_ROOT%" status --short --branch >> "%REPORT%" 2>&1
) else (
    >> "%REPORT%" echo.
    >> "%REPORT%" echo ============================================================
    >> "%REPORT%" echo BATCH LAUNCHER FAILURE DETAILS
    >> "%REPORT%" echo ============================================================
    >> "%REPORT%" echo Failure time: %DATE% %TIME%
    >> "%REPORT%" echo Failure reason: %FAILURE_REASON%
    >> "%REPORT%" echo Exit code: %EXIT_CODE%
)

echo.
echo [INFO] Diagnostic report:
echo        %REPORT%
echo.
echo Please provide the diagnostic report in the next ChatGPT chat.

:END
echo.
pause
exit /b %EXIT_CODE%
