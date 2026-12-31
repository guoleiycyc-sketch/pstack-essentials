#!/usr/bin/env bash
# pstack-essentials installer (self-contained)
# Installs the bundled pstack copy (pstack/ in this repo, 19 workflow skills
# + all principle-* skills + poteto-agent) into the host tool — no network
# access, no git required.
#
# Usage:
#   bash install.sh               → Claude Code, project-level: .claude/skills/ + poteto-agent subagent
#   bash install.sh --workbuddy   → Tencent WorkBuddy, global:    ~/.workbuddy/skills/ (no subagent mechanism)
set -euo pipefail

TARGET="claude"
[ "${1:-}" = "--workbuddy" ] && TARGET="workbuddy"

# 本包自带的 pstack 副本（发布前已完成白名单裁剪，无需运行时再筛）
SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)/pstack"
[ -d "$SRC/skills" ] || { echo "错误：未找到 $SRC/skills，请在本仓库完整副本中运行"; exit 1; }

EXPECTED_WORKFLOW=19
EXPECTED_PRINCIPLES=24

count() {
  local workflows=0 principles=0 n
  for d in "$1"/*/; do
    [ -d "$d" ] || continue
    n="$(basename "$d")"
    if [[ "$n" == principle-* ]]; then principles=$((principles + 1))
    else workflows=$((workflows + 1)); fi
  done
  echo "$workflows $principles"
}

if [ "$TARGET" = "workbuddy" ]; then
  echo "→ 目标：WorkBuddy 全局技能目录 ~/.workbuddy/skills/"
  DEST="$HOME/.workbuddy/skills"
  mkdir -p "$DEST"
  cp -R "$SRC/skills/"* "$DEST/"
  read -r w p <<<"$(count "$DEST")"
  echo
  echo "✅ WorkBuddy 安装完成：$w 个工作流技能 + $p 个原则技能"
  [ "$w" == "$EXPECTED_WORKFLOW" ] && [ "$p" == "$EXPECTED_PRINCIPLES" ] || {
    echo "⚠️ 数量与预期（$EXPECTED_WORKFLOW + $EXPECTED_PRINCIPLES）不符，请检查 $DEST"
  }
  echo "→ 重启 WorkBuddy 使技能加载。日常入口：/poteto-mode <任务描述>"
  echo "→ 说明：poteto-agent 子代理为 Claude Code 专属机制，WorkBuddy 上不安装；主入口照常工作，深层委派由 WorkBuddy 自身能力承担。"
  exit 0
fi

echo "→ 目标：Claude Code 项目级 .claude/（在项目根目录运行）"
echo "→ 拷贝技能与子代理…"
mkdir -p .claude/skills .claude/agents
cp -R "$SRC/skills/"* .claude/skills/
cp "$SRC/agents/poteto-agent.md" .claude/agents/

read -r w p <<<"$(count .claude/skills)"
echo
echo "✅ 安装完成：$w 个工作流技能 + $p 个原则技能，子代理 poteto-agent 就位"
[ "$w" == "$EXPECTED_WORKFLOW" ] && [ "$p" == "$EXPECTED_PRINCIPLES" ] || {
  echo "⚠️ 数量与预期（$EXPECTED_WORKFLOW + $EXPECTED_PRINCIPLES）不符，请检查 .claude/skills/"
}
echo "→ 请重开 Claude Code 会话使技能加载。日常入口：/poteto-mode <任务描述>"
