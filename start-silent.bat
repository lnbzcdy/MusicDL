@echo off
rem ============================================================
rem  MusicDL silent launcher (used by the MusicDL scheduled task)
rem  - No console window (task runs hidden in session 0)
rem  - Skips startup if port is already listening
rem  - Appends output to data\server.log
rem ============================================================
rem Node writes UTF-8 to the log, so keep the console at UTF-8 too
rem or %DATE% lines get written in GBK and turn into mojibake.
chcp 65001 >nul
cd /d "%~dp0"

rem ================= config =================
set HOST=127.0.0.1
set PORT=8000
rem set AUTH_PASSWORD=your-password
rem set GITHUB_TOKEN=ghp_xxx
rem ==========================================

if not exist "%~dp0data" mkdir "%~dp0data"
set "LOG=%~dp0data\server.log"

rem ---- already running? exit quietly ----
netstat -ano | findstr ":%PORT% " | findstr "LISTENING" >nul 2>&1
if not errorlevel 1 (
  echo [%DATE% %TIME%] port %PORT% already listening, skip start>> "%LOG%"
  exit /b 0
)

rem ---- locate node (PATH first, then bundled runtime) ----
set "NODE_EXE="
for %%I in (node.exe) do if not "%%~$PATH:I"=="" set "NODE_EXE=%%~$PATH:I"
if not defined NODE_EXE if exist "%~dp0runtime\node\node.exe" set "NODE_EXE=%~dp0runtime\node\node.exe"
if not defined NODE_EXE (
  echo [%DATE% %TIME%] ERROR node.exe not found, cannot start>> "%LOG%"
  exit /b 1
)

echo. >> "%LOG%"
echo [%DATE% %TIME%] starting MusicDL on %HOST%:%PORT% (node=%NODE_EXE%) >> "%LOG%"

set HOST=%HOST%
set PORT=%PORT%
"%NODE_EXE%" "%~dp0src\index.js" >> "%LOG%" 2>&1
set "RC=%ERRORLEVEL%"
echo [%DATE% %TIME%] MusicDL exited with code %RC% >> "%LOG%"
rem Non-zero exit propagates to Task Scheduler so it can auto-restart.
exit /b %RC%
