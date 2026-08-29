@echo off
setlocal EnableExtensions
cd /d "%~dp0"

set OUT=netlify-deploy
set OLDURL=https://akshaypatswal.github.io/
set PDF=Akshay_Kumar_Resume.pdf

echo ==================================================
echo   Build the Netlify deploy folder
echo ==================================================
echo.
echo   Source of truth is index.html in THIS folder.
echo   Always edit that one. This script copies it into
echo   %OUT%\ along with everything else the live
echo   site needs. Never edit files inside %OUT% directly -
echo   they get overwritten every time you run this.
echo.

if not exist "index.html" goto NOINDEX
if not exist "%OUT%" mkdir "%OUT%"

echo --------------------------------------------------
echo   What is your Netlify address?
echo.
echo   If you already know it, type it here - for example
echo   akshay-kumar.netlify.app - and the canonical and
echo   og:url tags in the copy will be corrected to match.
echo.
echo   Do not know it yet? Just press Enter. Deploy first,
echo   see what address Netlify gives you, rename the site,
echo   then run this again with the final address.
echo --------------------------------------------------
echo.

set SITEURL=
set /p SITEURL="Netlify address [Enter to skip]: "
echo.

if "%SITEURL%"=="" goto PLAINCOPY
goto REWRITE

:PLAINCOPY
copy /Y "index.html" "%OUT%\index.html" >nul
if errorlevel 1 goto COPYFAIL
echo [OK] index.html copied unchanged.
echo      Canonical URL still says %OLDURL%
echo      Re-run this with your real address once you have it.
goto AFTERHTML

:REWRITE
powershell -NoProfile -ExecutionPolicy Bypass -Command "$u='%SITEURL%'.Trim(); if(-not $u.StartsWith('http')){$u='https://'+$u}; if(-not $u.EndsWith('/')){$u=$u+'/'}; $c=[IO.File]::ReadAllText('%~dp0index.html'); $n=([regex]::Matches($c,[regex]::Escape('%OLDURL%'))).Count; $c=$c.Replace('%OLDURL%',$u); [IO.File]::WriteAllText('%~dp0%OUT%\index.html',$c,(New-Object Text.UTF8Encoding($false))); Write-Host ('[OK] index.html copied, ' + $n + ' URL reference(s) rewritten to ' + $u)"
if errorlevel 1 goto PSFAIL
goto AFTERHTML

:AFTERHTML
if exist "%PDF%" goto HAVEPDF
echo.
echo [!] %PDF% is NOT in this folder.
echo     Four buttons on the site link to it, so they will 404.
echo     Open your resume in Word, File - Save As - PDF, save it
echo     here with exactly that filename, then run this again.
goto DONELIST

:HAVEPDF
copy /Y "%PDF%" "%OUT%\%PDF%" >nul
echo [OK] %PDF% copied.

:DONELIST
echo.
echo --------------------------------------------------
echo   Contents of %OUT%\ :
echo --------------------------------------------------
dir /b "%OUT%"
echo.
echo   Next: drag the %OUT% FOLDER ITSELF onto the
echo   Netlify Drop page. Not the files inside it - the folder.
echo.

set OPENIT=
set /p OPENIT="Open the folder and Netlify Drop now? [y/n]: "
if /i not "%OPENIT%"=="y" goto FINISH
start "" explorer "%~dp0%OUT%"
start "" https://app.netlify.com/drop

:FINISH
echo.
echo Done.
pause
exit /b 0

:NOINDEX
echo [X] index.html not found in this folder.
echo     Run this script from the folder that contains index.html.
pause
exit /b 1

:COPYFAIL
echo [X] Could not copy index.html. Is it open in another program?
pause
exit /b 1

:PSFAIL
echo [X] The URL rewrite failed. Falling back to a plain copy.
copy /Y "index.html" "%OUT%\index.html" >nul
echo [OK] index.html copied unchanged instead.
goto AFTERHTML
