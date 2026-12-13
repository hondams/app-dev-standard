@echo off
setlocal EnableExtensions

rem ==================================================
rem Repository Context Generator
rem ==================================================

rem Repository root
pushd "%~dp0.."

if errorlevel 1 (
    echo ERROR: Cannot access repository root.
    exit /b 1
)

set "REPOSITORY_ROOT=%CD%"

rem Clear Git environment overrides within this script.
rem GIT_DIR is reserved by Git and must not be used as an output variable.
set "GIT_DIR="
set "GIT_WORK_TREE="
set "GIT_INDEX_FILE="

rem Output directories
set "OUTPUT_DIR=%REPOSITORY_ROOT%\.chatgpt\repository-context"
set "REPOSITORY_DIR=%OUTPUT_DIR%\repository"
set "OUTPUT_GIT_DIR=%OUTPUT_DIR%\git"

echo.
echo ==================================================
echo Generating Repository Context
echo ==================================================
echo Repository: %REPOSITORY_ROOT%
echo Output:     %OUTPUT_DIR%
echo.

rem --------------------------------------------------
rem 1. Verify Git repository
rem --------------------------------------------------

git -C "%REPOSITORY_ROOT%" rev-parse --show-toplevel >nul 2>&1

if errorlevel 1 (
    echo ERROR: Not a Git repository.
    goto :ERROR
)

rem --------------------------------------------------
rem 2. Verify clean working tree
rem --------------------------------------------------

set "DIRTY="

for /f "delims=" %%A in ('git -C "%REPOSITORY_ROOT%" status --porcelain --untracked-files=normal') do (
    set "DIRTY=1"
)

if defined DIRTY (
    echo ERROR: Uncommitted or untracked files detected.
    echo.
    git -C "%REPOSITORY_ROOT%" status --short
    echo.
    echo Please commit or remove all local changes before generating.
    goto :ERROR
)

rem --------------------------------------------------
rem 3. Create output directories
rem --------------------------------------------------

if not exist "%REPOSITORY_DIR%" (
    mkdir "%REPOSITORY_DIR%"
    if errorlevel 1 goto :ERROR
)

if not exist "%OUTPUT_GIT_DIR%" (
    mkdir "%OUTPUT_GIT_DIR%"
    if errorlevel 1 goto :ERROR
)

rem --------------------------------------------------
rem 4. Repository information
rem --------------------------------------------------

echo [1/6] Generating repository information...

(
    echo Repository Root:
    git -C "%REPOSITORY_ROOT%" rev-parse --show-toplevel
    echo.
    echo Remote:
    git -C "%REPOSITORY_ROOT%" remote -v
    echo.
    echo Current Branch:
    git -C "%REPOSITORY_ROOT%" branch --show-current
    echo.
    echo HEAD Commit:
    git -C "%REPOSITORY_ROOT%" rev-parse HEAD
    echo.
    echo HEAD Commit Date:
    git -C "%REPOSITORY_ROOT%" log -1 --format=%%cI
    echo.
) > "%REPOSITORY_DIR%\repository-info.txt"

if errorlevel 1 goto :ERROR

rem --------------------------------------------------
rem 5. Repository files
rem --------------------------------------------------

echo [2/6] Generating repository file list...

rem Only Git-tracked files are included.
git -C "%REPOSITORY_ROOT%" ls-files > "%REPOSITORY_DIR%\repository-files.txt"

if errorlevel 1 goto :ERROR

echo [3/6] Generating repository tree...

rem Only files committed in HEAD are included.
git -C "%REPOSITORY_ROOT%" ls-tree -r --name-only HEAD > "%REPOSITORY_DIR%\repository-tree.txt"

if errorlevel 1 goto :ERROR

rem --------------------------------------------------
rem 6. Git information
rem --------------------------------------------------

echo [4/6] Generating Git status...

git -C "%REPOSITORY_ROOT%" status --short --branch > "%OUTPUT_GIT_DIR%\git-status.txt"

if errorlevel 1 goto :ERROR

echo [5/6] Generating Git history...

git -C "%REPOSITORY_ROOT%" log -10 --date=iso --pretty=format:"%%h %%ad %%s" > "%OUTPUT_GIT_DIR%\git-log.txt"

if errorlevel 1 goto :ERROR

rem --------------------------------------------------
rem 7. Git differences
rem --------------------------------------------------

echo [6/6] Generating Git differences...

git -C "%REPOSITORY_ROOT%" diff HEAD > "%OUTPUT_GIT_DIR%\git-diff.txt"

if errorlevel 1 goto :ERROR

git -C "%REPOSITORY_ROOT%" diff --cached > "%OUTPUT_GIT_DIR%\git-diff-staged.txt"

if errorlevel 1 goto :ERROR

rem --------------------------------------------------
rem Success
rem --------------------------------------------------

echo.
echo ==================================================
echo Repository Context Generated Successfully
echo ==================================================
echo.
echo Repository: %REPOSITORY_DIR%
echo Git:        %OUTPUT_GIT_DIR%
echo.
echo Source:     Committed Git files only
echo Working Tree: Clean
echo.

popd
endlocal
exit /b 0


rem ==================================================
rem Error handling
rem ==================================================

:ERROR

echo.
echo ==================================================
echo ERROR: Failed to generate repository context.
echo ==================================================
echo.

popd
endlocal
exit /b 1
