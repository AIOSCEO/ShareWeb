@echo off
setlocal
cd /d "%~dp0"
set PORT=8088

where python >nul 2>nul
if %errorlevel%==0 (
  start "Static Site Server - close this window to stop" cmd /k python -m http.server %PORT% --bind 127.0.0.1
  goto :open
)

where py >nul 2>nul
if %errorlevel%==0 (
  start "Static Site Server - close this window to stop" cmd /k py -3 -m http.server %PORT% --bind 127.0.0.1
  goto :open
)

echo Python was not found. Please install Python, or serve this folder with any static web server.
pause
exit /b 1

:open
timeout /t 2 >nul
start "" http://127.0.0.1:%PORT%/
exit /b 0
