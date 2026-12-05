@echo off
title Neha Music Player
cd /d "%~dp0"
if not exist node_modules (
  echo Installing app files for the first time...
  call npm install
  if errorlevel 1 pause & exit /b 1
)
call npm start
pause
