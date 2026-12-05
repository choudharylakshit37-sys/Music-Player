@echo off
title Build Neha Music Player
cd /d "%~dp0"
echo Installing required packages...
call npm install
if errorlevel 1 pause & exit /b 1
echo Building Windows installer...
call npm run build:win
if errorlevel 1 pause & exit /b 1
echo.
echo Finished! Check the dist folder for the setup file.
pause
