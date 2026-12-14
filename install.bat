@echo off
setlocal enabledelayedexpansion
title DiscordNuke — installer
color 0D
chcp 65001 >nul

echo.
echo  ==================================================
echo     D I S C O R D N U K E   —   installer
echo  ==================================================
echo.

REM ==================================================
REM  EDIT THESE THREE LINES TO YOUR GITHUB
set "GH_USER=killywilly"
set "GH_REPO=discordnuke"
set "GH_BRANCH=main"
REM ==================================================

set "RAW=https://raw.githubusercontent.com/%GH_USER%/%GH_REPO%/%GH_BRANCH%"
set "DIR=%USERPROFILE%\DiscordNuke"

echo [*] target folder: %DIR%

where python >nul 2>&1
if errorlevel 1 (
    echo [x] Python not found.
    echo     install Python 3.10+ from https://www.python.org/downloads/
    echo     check "Add Python to PATH" during install.
    pause
    exit /b 1
)

if not exist "%DIR%" mkdir "%DIR%"
cd /d "%DIR%"

echo [*] downloading engine...
curl -sL "%RAW%/dsnuke.py" -o dsnuke.py
if not exist dsnuke.py (
    echo [x] download failed. check GH_USER / GH_REPO.
    pause
    exit /b 1
)

echo [*] installing dependencies...
python -m pip install --quiet --disable-pip-version-check --upgrade pip
python -m pip install --quiet --disable-pip-version-check requests

echo.
echo  ==================================================
echo   ready. fill the values below.
echo  ==================================================
echo.

set /p "TOKEN=Discord token: "
if "!TOKEN!"=="" (
    echo [x] token required.
    pause
    exit /b 1
)

echo.
echo  [!] Drag your avatar image here (from the pic you sent).
set /p "AVATAR=Avatar path (Enter=skip): "
set "AVATAR=!AVATAR:"=!"

echo.
set /p "UNAME=New username (Enter=ДСК СНЕСЕН ПЕРЕЕЗД В): "
if "!UNAME!"=="" set "UNAME=ДСК СНЕСЕН ПЕРЕЕЗД В"

set /p "GNAME=New guild name (Enter=https://discord.gg/Hg6BybNB6c): "
if "!GNAME!"=="" set "GNAME=https://discord.gg/Hg6BybNB6c"

echo.
echo [*] launching...
echo.
python dsnuke.py --quick "!TOKEN!" "!AVATAR!" "!UNAME!" "!GNAME!"

echo.
pause
