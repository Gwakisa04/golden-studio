@echo off
title GOLDEN eCard Studio
cd /d "%~dp0"

rem Pick a free port (8000 was taken by another local server - Laravel/PHP)
set PORT=
for %%P in (8765 8766 8767 8768 8769) do (
  if not defined PORT (
    netstat -ano | findstr /C:":%%P " | findstr /C:"LISTENING" >nul
    if errorlevel 1 set PORT=%%P
  )
)
if not defined PORT set PORT=8765

where python >nul 2>&1
if errorlevel 1 (
  echo Python was not found. Please install Python 3 from python.org and try again.
  pause
  exit /b 1
)

echo.
echo   GOLDEN eCard Studio is starting...
echo   Open this address in your browser:  http://127.0.0.1:%PORT%
echo   (Keep this window open. Press Ctrl+C to stop.)
echo.
start "" http://127.0.0.1:%PORT%
python -m http.server %PORT% --bind 127.0.0.1
pause
