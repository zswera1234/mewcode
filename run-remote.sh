#!/usr/bin/env bash
# MewCode 浏览器模式启动脚本（Docker + uv）
#
# 用法：
#   1. 在 .mewcode/config.yaml 里填好 api_key（推荐，最简单）
#   2. 或先执行 export DEEPSEEK_API_KEY=sk-xxx（不落盘，更安全）
#   3. 运行：bash run-remote.sh
#   4. 浏览器打开 http://localhost:18888
#
# 停止：Ctrl+C
set -e

cd "$(dirname "$0")"

# 如果设置了 DEEPSEEK_API_KEY 环境变量，就传给容器（覆盖 config.yaml 里留空的 key）
EXTRA_ENV=()
if [ -n "${DEEPSEEK_API_KEY:-}" ]; then
  EXTRA_ENV=(-e "OPENAI_API_KEY=${DEEPSEEK_API_KEY}")
fi

echo "MewCode 浏览器模式启动中..."
echo ">>> 请打开 http://localhost:18888"
echo ">>> 按 Ctrl+C 停止"
echo

docker run --rm \
  -p 18888:18888 \
  -v "$(pwd):/app" \
  -w /app \
  "${EXTRA_ENV[@]}" \
  ghcr.io/astral-sh/uv:debian \
  uv run python -m mewcode --remote
