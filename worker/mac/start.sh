#!/usr/bin/env bash
# 启动 worker：拨上 master 即自动注册（注册与启动一体）。
cd "$(dirname "$0")" || exit 1
mkdir -p logs models instances bin
if [ ! -f config.json ]; then
  echo "[错误] 缺少 config.json，请先按 README.txt 配置 master 地址 / CA 证书 / token。"
  exit 1
fi
chmod +x MsuanOS-worker.bin 2>/dev/null
nohup ./MsuanOS-worker.bin >> logs/worker.log 2>&1 &
echo "worker 已启动 (pid $!)，日志见 logs/worker.log"
echo "停止请运行 ./stop.sh"