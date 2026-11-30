@echo off
chcp 65001 >nul
cd /d "%~dp0"

rem ================= config =================
rem Local-only access. Change HOST to 0.0.0.0 for LAN access.
set HOST=127.0.0.1
set PORT=8000

rem Uncomment to enable a login password.
rem set AUTH_PASSWORD=your-password

rem Optional: raise GitHub API quota when pulling source packs.
rem set GITHUB_TOKEN=ghp_xxx
rem ==========================================

rem ---- already running? just open the browser ----
netstat -ano | findstr ":%PORT% " | findstr "LISTENING" >nul
if not errorlevel 1 (
  echo MusicDL is already running on port %PORT%. Opening browser...
  start "" "http://%HOST%:%PORT%"
  ping -n 3 127.0.0.1 >nul 2>&1
  exit /b 0
)

rem ---- locate node (it may not be in system PATH) ----
set "NODE_EXE="
for %%I in (node.exe) do if not "%%~$PATH:I"=="" set "NODE_EXE=%%~$PATH:I"
if not defined NODE_EXE if exist "%~dp0runtime\node\node.exe" set "NODE_EXE=%~dp0runtime\node\node.exe"
if not defined NODE_EXE if exist "C:\Users\Administrator\.workbuddy\binaries\node\versions\22.22.2-6\node.exe" set "NODE_EXE=C:\Users\Administrator\.workbuddy\binaries\node\versions\22.22.2-6\node.exe"
if not defined NODE_EXE (
  echo [MusicDL] node.exe not found.
  echo Install Node.js 22+ or edit NODE_EXE in this file.
  pause
  exit /b 1
)

echo ================================================
echo   MusicDL  -  http://%HOST%:%PORT%
echo   Keep this window open. Close it to stop.
echo ================================================
echo.

start "" /min powershell -NoProfile -WindowStyle Hidden -Command "Start-Sleep -Seconds 3; Start-Process 'http://%HOST%:%PORT%'"
"%NODE_EXE%" src\index.js

echo.
echo Server stopped.
pause
