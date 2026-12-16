#!/usr/bin/env bash
# 停止 worker：优雅退出（停实例 + 向 master 发 leave 注销），停止与卸载一体。
cd "$(dirname "$0")" || exit 1
./MsuanOS-worker.bin -stop
if [ -f worker.pid ]; then
  PID=$(cat worker.pid)
  echo "等待超时，强制结束残留进程 $PID"
  kill -9 "$PID" 2>/dev/null
  rm -f worker.pid
fi
echo "worker 已停止"