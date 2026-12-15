@echo off
rem Auto-start version of start-sender.bat: started at Windows login (Startup folder).
rem Restarts the sender by itself if it stops or crashes. Close this window to stop it.
title IPO Alerts sender (auto)
cd /d "%~dp0"
if not exist node_modules (
  echo Installing for the first time...
  call npm install
)
:loop
echo [%date% %time%] Starting sender...
node --env-file=.env sender.js
echo [%date% %time%] Sender stopped. Restarting in 15 seconds (close this window to stop)...
timeout /t 15 /nobreak >nul
goto loop
