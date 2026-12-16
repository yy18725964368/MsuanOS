#!/usr/bin/env bash
# worker 桌面配置面板：本机浏览器打开 127.0.0.1 面板，配置读写/环境自检/启停/下载说明一站式。
# 只监听 127.0.0.1，不开放任何入站端口；Ctrl+C 退出（不影响已启动的 worker）。
cd "$(dirname "$0")" || exit 1
if [ ! -f MsuanOS-workerconf.bin ]; then
  echo "[错误] 缺少 MsuanOS-workerconf.bin，请确认本目录是完整的 worker 包。"
  exit 1
fi
chmod +x MsuanOS-workerconf.bin 2>/dev/null
./MsuanOS-workerconf.bin
