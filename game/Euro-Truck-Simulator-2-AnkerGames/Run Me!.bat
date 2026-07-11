@echo off
chcp 65001 >nul 2>&1
setlocal EnableExtensions

set "SCRIPT_DIR=%~dp0"
if "%SCRIPT_DIR:~-1%"=="\" set "SCRIPT_DIR=%SCRIPT_DIR:~0,-1%"

set "GAME_DIR=%SCRIPT_DIR%\Euro Truck Simulator 2"
set "GAME_EXE=%SCRIPT_DIR%\Euro Truck Simulator 2\bin\win_x64\eurotrucks2.exe"

if not exist "%GAME_EXE%" (
    echo EXE not found: %GAME_EXE%
    pause
    exit /b 1
)

pushd "%GAME_DIR%"
start "" /wait "%GAME_EXE%"
popd
exit /b %ERRORLEVEL%
