@echo off
rem worker 桌面配置面板：本机浏览器打开 127.0.0.1 面板，配置读写/环境自检/启停/下载说明一站式。
rem 只监听 127.0.0.1，不开放任何入站端口；关闭本面板窗口即退出（不影响已启动的 worker）。
cd /d "%~dp0"
if not exist MsuanOS-workerconf.exe (
  echo [错误] 缺少 MsuanOS-workerconf.exe，请确认本目录是完整的 worker 包。
  pause
  exit /b 1
)
start "worker 配置面板（关闭此窗口即退出）" /min MsuanOS-workerconf.exe
echo 面板已启动；若无浏览器自动弹出，手动访问上方打印的地址。
