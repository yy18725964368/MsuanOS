@echo off
rem 启动 worker：拨上 master 即自动注册（注册与启动一体）。
cd /d "%~dp0"
if not exist logs mkdir logs
if not exist models mkdir models
if not exist instances mkdir instances
if not exist bin mkdir bin
if not exist config.json (
  echo [错误] 缺少 config.json，请先按 README.txt 配置 master 地址 / CA 证书 / token。
  pause
  exit /b 1
)
start "" /B cmd /c "MsuanOS-worker.exe >> logs\worker.log 2>&1"
echo worker 已启动，日志见 logs\worker.log
echo 停止请运行 stop.bat