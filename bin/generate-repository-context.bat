@echo off
setlocal

rem ==================================================
rem Repository Context Generator
rem ==================================================

rem Repository root
pushd "%~dp0.."

if errorlevel 1 (
    echo ERROR: Cannot access repository root.
    exit /b 1
)

rem Output directory
set "OUTPUT_DIR=%~dp0repository-context"

if not exist "%OUTPUT_DIR%" mkdir "%OUTPUT_DIR%"

echo.
echo Generating repository context...
echo Repository: %CD%
echo.

rem 1. Repository information
(
    echo Repository Root:
    git rev-parse --show-toplevel
    echo.
    echo Remote:
    git remote -v
    echo.
    echo Current Branch:
    git branch --show-current
    echo.
    echo HEAD Commit:
    git rev-parse HEAD
    echo.
    echo HEAD Commit Date:
    git log -1 --format=%%cI
    echo.
) > "%OUTPUT_DIR%\repository-info.txt"

rem 2. Repository file list
git ls-files > "%OUTPUT_DIR%\repository-files.txt"

rem 3. Repository tree
git ls-tree -r --name-only HEAD > "%OUTPUT_DIR%\repository-tree.txt"

rem 4. Git status
git status --short --branch > "%OUTPUT_DIR%\git-status.txt"

rem 5. Latest commit information
git log -10 --date=iso --pretty=format:"%%h %%ad %%s" > "%OUTPUT_DIR%\git-log.txt"

echo.
echo Repository context generated.
echo Output: %OUTPUT_DIR%
echo.

popd
endlocal
exit /b 0
