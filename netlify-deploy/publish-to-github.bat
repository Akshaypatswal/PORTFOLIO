@echo off
setlocal EnableExtensions
cd /d "%~dp0"

set REPO=Akshaypatswal.github.io
set OWNER=Akshaypatswal
set REMOTE=https://github.com/%OWNER%/%REPO%.git

echo ==================================================
echo   Publish portfolio to GitHub Pages
echo ==================================================
echo.

REM ---------- Check Git ----------
where git >nul 2>nul
if errorlevel 1 (
  echo [X] Git is not installed on this computer.
  echo.
  echo     Option 1 - install Git for Windows, then run this file again:
  echo               https://git-scm.com/download/win
  echo.
  echo     Option 2 - skip Git entirely and use the drag-and-drop steps
  echo               in PUBLISH-STEPS.md. Nothing to install.
  echo.
  pause
  exit /b 1
)
echo [OK] Git found.
echo.

REM ---------- Check resume ----------
if not exist "Akshay_Kumar_Resume.pdf" (
  echo [!] WARNING: Akshay_Kumar_Resume.pdf is not in this folder.
  echo     Four buttons on the site link to it. They will 404 until you add it.
  echo     You can add it later and run this file again.
  echo.
)

REM ---------- Confirm repo exists ----------
echo STEP 1 - Create the repo on GitHub first, if you have not already.
echo.
echo     Go to:  https://github.com/new
echo     Name:   %REPO%
echo     Set it PUBLIC. Do NOT add a README, .gitignore, or license.
echo     The repo must be completely empty.
echo.
set /p CONFIRM="Has the empty repo been created? [y/n]: "
if /i not "%CONFIRM%"=="y" (
  echo.
  echo No problem - create it, then run this file again.
  pause
  exit /b 0
)
echo.

REM ---------- Identity ----------
git config user.email >nul 2>nul
if errorlevel 1 (
  echo [..] Setting commit identity for this repo.
  git config user.email "kumarakshay39735@gmail.com"
  git config user.name "Akshay Kumar"
)

REM ---------- Init ----------
if not exist ".git" (
  echo [..] Initialising repository.
  git init >nul
)
git branch -M main >nul 2>nul

REM ---------- Commit ----------
echo [..] Staging files.
git add -A
git commit -m "Publish portfolio site" >nul 2>nul
if errorlevel 1 (
  echo [OK] Nothing new to commit - files already saved.
) else (
  echo [OK] Files committed.
)
echo.

REM ---------- Remote ----------
git remote get-url origin >nul 2>nul
if errorlevel 1 (
  git remote add origin %REMOTE%
) else (
  git remote set-url origin %REMOTE%
)
echo [OK] Remote set to %REMOTE%
echo.

REM ---------- Push ----------
echo [..] Pushing to GitHub.
echo      A browser window may open asking you to sign in to GitHub.
echo      That is normal - sign in and come back here.
echo.
git push -u origin main
if errorlevel 1 (
  echo.
  echo [X] Push failed. Most common reasons:
  echo     - You cancelled the GitHub sign-in prompt.
  echo     - The repo name on GitHub is not exactly %REPO%
  echo     - The repo is not empty. If it has a README, delete the repo
  echo       and create it again with nothing in it.
  echo.
  pause
  exit /b 1
)

echo.
echo ==================================================
echo   DONE
echo ==================================================
echo.
echo   Your site will be live in 1-2 minutes at:
echo   https://akshaypatswal.github.io/
echo.
echo   To update it later, just run this file again after
echo   editing index.html.
echo.
pause
