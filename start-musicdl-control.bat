@echo off
rem ============================================================
rem  Manual start / stop / status helper for MusicDL
rem    start-musicdl-control.bat start|stop|status|open
rem ============================================================
chcp 65001 >nul
setlocal
set PORT=8000
set TASK=MusicDL

if /i "%~1"=="start"  goto :start
if /i "%~1"=="stop"   goto :stop
if /i "%~1"=="status" goto :status
if /i "%~1"=="open"   goto :open
goto :status

:start
powershell -NoProfile -Command "Start-ScheduledTask -TaskName '%TASK%'"
echo [OK] 已请求启动 MusicDL
goto :status

:stop
powershell -NoProfile -Command "$p=(Get-NetTCPConnection -LocalPort %PORT% -State Listen -ErrorAction SilentlyContinue).OwningProcess; if($p){Stop-Process -Id $p -Force; '已停止 PID ' + $p}else{'服务未运行'}"
goto :eof

:status
echo.
netstat -ano | findstr ":%PORT% " | findstr "LISTENING"
if errorlevel 1 (
  echo [状态] MusicDL 未运行  ^(端口 %PORT% 空闲^)
) else (
  echo [状态] MusicDL 正在运行
)
powershell -NoProfile -Command "$i=Get-ScheduledTaskInfo -TaskName '%TASK%' -ErrorAction SilentlyContinue; if($i){'任务上次运行: ' + $i.LastRunTime}"
echo.
goto :eof

:open
start "" "http://127.0.0.1:%PORT%"
goto :eof
