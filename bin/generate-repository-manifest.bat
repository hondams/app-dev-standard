@echo off
setlocal

rem Generate repository manifest using PowerShell.
rem The script locates the Git repository automatically.

powershell.exe ^
    -NoLogo ^
    -NoProfile ^
    -ExecutionPolicy Bypass ^
    -File "%~dp0generate-repository-manifest.ps1" %*

set "EXIT_CODE=%ERRORLEVEL%"

if not "%EXIT_CODE%"=="0" (
    echo.
    echo ERROR: Repository manifest generation failed.
)

exit /b %EXIT_CODE%
