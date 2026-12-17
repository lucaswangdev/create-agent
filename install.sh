#!/usr/bin/env bash
# 将 create-agent skill 安装到 Claude Code / Codex / pi
# 用法：
#   ./install.sh                 安装到所有平台（全局）
#   ./install.sh claude pi       只安装到指定平台
#   ./install.sh --project       安装到当前目录的项目级位置
#   ./install.sh --link          使用软链接而非复制（便于随仓库更新）
set -euo pipefail

SRC="$(cd "$(dirname "$0")" && pwd)/skills/create-agent"
NAME="create-agent"
SCOPE="global"
MODE="copy"
TARGETS=()

for arg in "$@"; do
  case "$arg" in
    --project) SCOPE="project" ;;
    --link)    MODE="link" ;;
    claude|codex|pi) TARGETS+=("$arg") ;;
    -h|--help) sed -n '2,7p' "$0"; exit 0 ;;
    *) echo "未知参数: $arg" >&2; exit 1 ;;
  esac
done
[ ${#TARGETS[@]} -eq 0 ] && TARGETS=(claude codex pi)

dest_dir() {
  case "$1:$SCOPE" in
    claude:global)  echo "$HOME/.claude/skills" ;;
    claude:project) echo ".claude/skills" ;;
    codex:global)   echo "$HOME/.codex/skills" ;;
    codex:project)  echo ".codex/skills" ;;
    pi:global)      echo "$HOME/.pi/agent/skills" ;;
    pi:project)     echo ".pi/skills" ;;
  esac
}

for t in "${TARGETS[@]}"; do
  base="$(dest_dir "$t")"
  mkdir -p "$base"
  rm -rf "$base/$NAME"
  if [ "$MODE" = "link" ]; then ln -s "$SRC" "$base/$NAME"; else cp -R "$SRC" "$base/$NAME"; fi
  echo "✓ $t -> $base/$NAME ($MODE)"
done
echo "完成。目录约定可能随工具版本变化，如路径不生效请对照对应工具的最新文档。"
