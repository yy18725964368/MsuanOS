@echo off
rem 停止 worker：优雅退出（停实例 + 向 master 发 leave 注销），停止与卸载一体。
setlocal enabledelayedexpansion
cd /d "%~dp0"
MsuanOS-worker.exe -stop
if exist worker.pid (
  set /p WPID=<worker.pid
  echo 等待超时，强制结束残留进程 !WPID!
  taskkill /PID !WPID! /F >nul 2>&1
  del worker.pid >nul 2>&1
)
endlocal
echo worker 已停止