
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

rem Verify Git repository
git rev-parse --show-toplevel >nul 2>&1

if errorlevel 1 (
    echo ERROR: Current directory is not a Git repository.
    popd
    exit /b 1
)

rem Output directories
set "OUTPUT_DIR=%CD%\.chatgpt\repository-context"
set "REPOSITORY_DIR=%OUTPUT_DIR%\repository"
set "GIT_DIR=%OUTPUT_DIR%\git"

if not exist "%REPOSITORY_DIR%" mkdir "%REPOSITORY_DIR%"
if not exist "%GIT_DIR%" mkdir "%GIT_DIR%"

echo.
echo ==================================================
echo Generating Repository Context
echo ==================================================
echo Repository: %CD%
echo Output:     %OUTPUT_DIR%
echo.

rem --------------------------------------------------
rem 1. Repository information
rem --------------------------------------------------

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
) > "%REPOSITORY_DIR%\repository-info.txt"

if errorlevel 1 goto :error

rem --------------------------------------------------
rem 2. Repository file list
rem --------------------------------------------------

git ls-files --cached > "%REPOSITORY_DIR%\repository-files.txt"

if errorlevel 1 goto :error

rem --------------------------------------------------
rem 3. Repository tree / current file paths
rem
rem Includes:
rem - Tracked files
rem - Untracked files (excluding Git-ignored files)
rem --------------------------------------------------

git ls-files --cached --others --exclude-standard > "%REPOSITORY_DIR%\repository-tree.txt"

if errorlevel 1 goto :error

rem --------------------------------------------------
rem 4. Git status
rem --------------------------------------------------

git status --short --branch --untracked-files=all > "%GIT_DIR%\git-status.txt"

if errorlevel 1 goto :error

rem --------------------------------------------------
rem 5. Git branch
rem --------------------------------------------------

(
    echo Current Branch:
    git branch --show-current
    echo.
    echo Branch List:
    git branch -vv
) > "%GIT_DIR%\git-branch.txt"

if errorlevel 1 goto :error

rem --------------------------------------------------
rem 6. Latest commit information
rem --------------------------------------------------

git log -10 --date=iso --pretty=format:"%%h %%ad %%s" > "%GIT_DIR%\git-log.txt"

if errorlevel 1 goto :error

rem --------------------------------------------------
rem 7. Unstaged changes
rem --------------------------------------------------

git diff --no-ext-diff --binary > "%GIT_DIR%\git-diff.txt"

if errorlevel 1 goto :error

rem --------------------------------------------------
rem 8. Staged changes
rem --------------------------------------------------

git diff --cached --no-ext-diff --binary > "%GIT_DIR%\git-diff-staged.txt"

if errorlevel 1 goto :error

rem --------------------------------------------------
rem 9. Untracked file list
rem
rem Note:
rem Untracked file contents are not included here.
rem Use Git Patch workflow for their contents.
rem --------------------------------------------------

git ls-files --others --exclude-standard > "%GIT_DIR%\git-untracked-files.txt"

if errorlevel 1 goto :error

rem --------------------------------------------------
rem Completion
rem --------------------------------------------------

echo.
echo ==================================================
echo Repository Context Generated Successfully
echo ==================================================
echo.
echo Repository: %REPOSITORY_DIR%
echo Git:        %GIT_DIR%
echo.

popd
endlocal
exit /b 0

:error
echo.
echo ERROR: Failed to generate repository context.
echo.

popd
endlocal
exit /b 1
