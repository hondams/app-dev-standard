@echo off
setlocal EnableExtensions EnableDelayedExpansion

rem ============================================================
rem Apply all .patch / .diff files from .chatgpt\patches
rem to the Git working tree.
rem
rem Patch encoding policy:
rem   - UTF-8
rem   - No BOM
rem   - LF line endings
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

rem Confirm Git repository.
git -C "%REPO_ROOT%" rev-parse --show-toplevel >nul 2>&1
if errorlevel 1 (
    echo [ERROR] The parent folder of bin is not a Git repository.
    goto :FAIL
)

rem Confirm patch folder.
if not exist "%PATCH_DIR%\" (
    echo [ERROR] Patch folder does not exist.
    goto :FAIL
)

rem Check tracked working-tree changes.
git -C "%REPO_ROOT%" diff --quiet
if errorlevel 1 (
    echo [ERROR] Tracked working-tree changes were found.
    goto :FAIL
)

rem Check staged changes.
git -C "%REPO_ROOT%" diff --cached --quiet
if errorlevel 1 (
    echo [ERROR] Staged changes were found.
    goto :FAIL
)

rem Check whether Python is available.
python --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Python is required for patch encoding validation.
    goto :FAIL
)

rem Count patch files.
set "PATCH_COUNT=0"
for %%F in ("%PATCH_DIR%\*.patch" "%PATCH_DIR%\*.diff") do (
    if exist "%%~fF" set /a PATCH_COUNT+=1
)

if "!PATCH_COUNT!"=="0" (
    echo [INFO] No patch files found. Nothing to apply.
    goto :SUCCESS
)

echo [INFO] Found !PATCH_COUNT! patch file(s).
echo.
echo The files will be applied in alphabetical order.
echo Each patch is validated immediately before application.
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
        echo [VALIDATE] %%~nxF

        python -c "import pathlib,sys; p=pathlib.Path(sys.argv[1]); b=p.read_bytes(); bom=b.startswith((b'\xef\xbb\xbf',b'\xff\xfe',b'\xfe\xff')); crlf=b'\r\n' in b; barecr=b'\r' in b.replace(b'\r\n',b''); valid=True; errors=[]; errors.append('BOM detected') if bom else None; errors.append('CRLF detected') if crlf else None; errors.append('CR-only line ending detected') if barecr else None; exec('try:\n b.decode(\"utf-8\", errors=\"strict\")\nexcept UnicodeDecodeError as e:\n errors.append(\"Invalid UTF-8: \" + str(e))'); print('\n'.join('[ERROR] '+e for e in errors)); sys.exit(1 if errors else 0)" "%%~fF"

        if errorlevel 1 (
            echo [ERROR] Patch encoding validation failed: %%~nxF
            goto :FAIL
        )

        echo [CHECK] %%~nxF

        git -C "%REPO_ROOT%" apply --check "%%~fF"
        if errorlevel 1 (
            echo [ERROR] Patch check failed: %%~nxF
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
echo [SUCCESS] Applied !APPLIED_COUNT! patch file(s).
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
