@echo off
setlocal

rem Generate repository manifest using PowerShell.
rem The script locates the Git repository automatically.

powershell.exe ^
    -NoLogo ^
    -NoProfile ^
    -NonInteractive ^
    -ExecutionPolicy Bypass ^
    -File "%~dp0generate-repository-manifest.ps1" %*

set "EXIT_CODE=%ERRORLEVEL%"

if not "%EXIT_CODE%"=="0" (
    echo.
    echo ERROR: Repository manifest generation failed.
    echo Exit code: %EXIT_CODE%
)

exit /b %EXIT_CODE%