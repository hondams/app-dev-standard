@echo off
setlocal EnableExtensions

rem ============================================================
rem Apply ChatGPT patch using PowerShell.
rem
rem Patch:
rem   .chatgpt\patches\update.patch
rem
rem Requirements:
rem   - Git for Windows
rem   - Windows PowerShell 5.1 or later
rem ============================================================

set "SCRIPT_DIR=%~dp0"
set "PS_SCRIPT=%SCRIPT_DIR%apply-chatgpt-patches.ps1"

echo.
echo ============================================================
echo  Apply ChatGPT Patch
echo ============================================================
echo.

if not exist "%PS_SCRIPT%" (
    echo [ERROR] PowerShell script not found:
    echo         "%PS_SCRIPT%"
    goto :FAIL
)

where powershell.exe >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Windows PowerShell was not found.
    goto :FAIL
)

powershell.exe ^
    -NoLogo ^
    -NoProfile ^
    -ExecutionPolicy Bypass ^
    -File "%PS_SCRIPT%"

set "EXIT_CODE=%ERRORLEVEL%"

if not "%EXIT_CODE%"=="0" (
    echo.
    echo [FAILED] Patch application failed.
    goto :FAIL
)

echo.
echo [SUCCESS] Patch processing completed.
goto :END

:FAIL
set "EXIT_CODE=1"

:END
echo.
pause
exit /b %EXIT_CODE%