@echo off
rem Silent launcher used by the Windows Startup entry (MusicDL.vbs).
rem Runs the server with no console window and appends output to data\server.log
chcp 65001 >nul
cd /d "%~dp0"

rem ================= config =================
rem Change HOST to 0.0.0.0 if you need LAN / phone access.
set HOST=127.0.0.1
set PORT=8000

rem Uncomment to enable a login password.
rem set AUTH_PASSWORD=your-password

rem Optional: raise GitHub API quota when pulling source packs.
rem set GITHUB_TOKEN=ghp_xxx
rem ==========================================

rem ---- locate node (it may not be in system PATH) ----
set "NODE_EXE="
for %%I in (node.exe) do if not "%%~$PATH:I"=="" set "NODE_EXE=%%~$PATH:I"
if not defined NODE_EXE if exist "C:\Users\Administrator\.workbuddy\binaries\node\versions\22.22.2-6\node.exe" set "NODE_EXE=C:\Users\Administrator\.workbuddy\binaries\node\versions\22.22.2-6\node.exe"
if not defined NODE_EXE (
  echo [%DATE% %TIME%] node.exe not found>> "%~dp0data\server.log"
  exit /b 1
)

if not exist "%~dp0data" mkdir "%~dp0data"
echo. >> "%~dp0data\server.log"
echo [%DATE% %TIME%] starting MusicDL on %HOST%:%PORT% >> "%~dp0data\server.log"

"%NODE_EXE%" src\index.js >> "%~dp0data\server.log" 2>&1
