@echo off
setlocal
cd /d "%~dp0"

set "PORT=8000"
set "URL=http://localhost:%PORT%"

rem Reuse an existing server on this port if one is already running.
netstat -ano | findstr ":%PORT% " | findstr "LISTENING" >nul 2>&1
if not errorlevel 1 (
  echo Server already running on %PORT%, opening browser...
  start "" "%URL%"
  exit /b 0
)

where python >nul 2>&1
if errorlevel 1 (
  echo Python not found. Please install Python 3 and add it to PATH.
  pause
  exit /b 1
)

echo Starting local HTTP server at %URL% ...
start "Local Subtitle Server" /min cmd /c python -m http.server %PORT%

set /a tries=0
:wait
timeout /t 1 /nobreak >nul
set /a tries+=1
netstat -ano | findstr ":%PORT% " | findstr "LISTENING" >nul 2>&1
if not errorlevel 1 goto ready
if %tries% LSS 15 goto wait
echo Failed to start server. Please check Python installation and port %PORT%.
pause
exit /b 1

:ready
echo Server is up. Opening browser...
start "" "%URL%"
exit /b 0
