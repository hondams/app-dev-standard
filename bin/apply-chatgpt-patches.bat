@echo off
setlocal EnableExtensions

rem ============================================================
rem Apply all .patch / .diff files from .chatgpt\patches
rem to the Git working tree.
rem
rem Expected layout:
rem   repository-root\
rem     .chatgpt\patches\*.patch
rem     .chatgpt\patches\*.diff
rem     bin\apply-chatgpt-patches.bat
rem ============================================================

set "SCRIPT_DIR=%~dp0"
for %%I in ("%SCRIPT_DIR%..") do set "REPO_ROOT=%%~fI"
set "PATCH_DIR=%REPO_ROOT%\.chatgpt\patches"

echo.
echo [INFO] Repository : "%REPO_ROOT%"
echo [INFO] Patch folder: "%PATCH_DIR%"
echo.

rem Confirm that this script is inside the expected Git repository.
git -C "%REPO_ROOT%" rev-parse --show-toplevel >nul 2>&1
if errorlevel 1 (
    echo [ERROR] The parent folder of bin is not a Git repository.
    goto :FAIL
)

rem Confirm the patch folder exists.
if not exist "%PATCH_DIR%\" (
    echo [ERROR] Patch folder does not exist.
    echo         Create "%PATCH_DIR%" and place patch files there.
    goto :FAIL
)

rem Refuse to apply over tracked local modifications.
rem Untracked files are allowed; this permits the patch files themselves.
git -C "%REPO_ROOT%" diff --quiet
if errorlevel 1 (
    echo [ERROR] Tracked working-tree changes were found.
    echo         Commit, stash, or otherwise protect them before applying patches.
    goto :FAIL
)

git -C "%REPO_ROOT%" diff --cached --quiet
if errorlevel 1 (
    echo [ERROR] Staged changes were found.
    echo         Commit or unstage them before applying patches.
    goto :FAIL
)

rem Count supported patch files.
set "PATCH_COUNT=0"
for %%F in ("%PATCH_DIR%\*.patch" "%PATCH_DIR%\*.diff") do (
    if exist "%%~fF" set /a PATCH_COUNT+=1
)

if "%PATCH_COUNT%"=="0" (
    echo [INFO] No .patch or .diff files were found. Nothing to apply.
    goto :SUCCESS
)

echo [INFO] Found %PATCH_COUNT% patch file(s).
echo.
echo The files will be applied in alphabetical order.
echo Each patch is checked immediately before it is applied.
echo.

choice /C YN /N /M "Apply these patches? [Y/N] "
if errorlevel 2 (
    echo [INFO] Cancelled by user.
    goto :SUCCESS
)

set "APPLIED_COUNT=0"

for %%F in ("%PATCH_DIR%\*.patch" "%PATCH_DIR%\*.diff") do (
    if exist "%%~fF" (
        echo.
        echo [CHECK] %%~nxF
        git -C "%REPO_ROOT%" apply --check "%%~fF"
        if errorlevel 1 (
            echo [ERROR] Patch check failed: %%~nxF
            echo         No further patches will be applied.
            goto :FAIL
        )

        echo [APPLY] %%~nxF
        git -C "%REPO_ROOT%" apply "%%~fF"
        if errorlevel 1 (
            echo [ERROR] Failed to apply: %%~nxF
            goto :FAIL
        )

        set /a APPLIED_COUNT+=1
    )
)

echo.
echo [SUCCESS] Applied %APPLIED_COUNT% patch file(s).
echo.
echo [INFO] Review the result with:
echo        git -C "%REPO_ROOT%" status
echo        git -C "%REPO_ROOT%" diff
goto :SUCCESS

:SUCCESS
echo.
pause
exit /b 0

:FAIL
echo.
echo [FAILED] Patch application stopped.
echo          Review the messages above and inspect the working tree.
echo.
pause
exit /b 1
