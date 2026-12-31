#!/usr/bin/env bash
# pstack-essentials installer
# Installs pstack (github.com/backnotprop/pstack) trimmed to the non-programmer
# shortlist: 19 workflow skills + all principle-* skills.
#
# Usage (run from the project root for Claude Code):
#   bash install.sh               → Claude Code, project-level: .claude/skills/ + poteto-agent subagent
#   bash install.sh --workbuddy   → Tencent WorkBuddy, global:    ~/.workbuddy/skills/ (no subagent mechanism)
set -euo pipefail

REPO="https://github.com/backnotprop/pstack"

TARGET="claude"
[ "${1:-}" = "--workbuddy" ] && TARGET="workbuddy"

# Non-programmer workflow shortlist (principle-* skills are always kept).
WORKFLOW=(
  poteto-mode poteto-help
  in-your-own-words sharpen reframe
  how why teach recall ketchup
  arena swarm
  unslop bro technical-writing
  reflect show-me-your-work figure-it-out automate-me
)

is_kept() {
  local n="$1"
  [[ "$n" == principle-* ]] && return 0
  local w
  for w in "${WORKFLOW[@]}"; do [[ "$w" == "$n" ]] && return 0; done
  return 1
}

command -v git >/dev/null 2>&1 || { echo "错误：未找到 git，请先安装 git"; exit 1; }

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

echo "→ 克隆镜像仓（浅克隆）…"
git clone --depth 1 --quiet "$REPO" "$TMP/pstack"

if [ "$TARGET" = "workbuddy" ]; then
  echo "→ 目标：WorkBuddy 全局技能目录 ~/.workbuddy/skills/"
  DEST="$HOME/.workbuddy/skills"
  mkdir -p "$DEST"
  cp -R "$TMP/pstack/skills/"* "$DEST/"
  removed=0
  for d in "$DEST"/*/; do
    n="$(basename "$d")"
    if ! is_kept "$n"; then
      rm -rf "$DEST/$n"
      removed=$((removed + 1))
    fi
  done
  kept_workflows=0; kept_principles=0
  for d in "$DEST"/*/; do
    n="$(basename "$d")"
    if [[ "$n" == principle-* ]]; then kept_principles=$((kept_principles + 1))
    else kept_workflows=$((kept_workflows + 1)); fi
  done
  echo
  echo "✅ WorkBuddy 安装完成：$kept_workflows 个工作流技能 + $kept_principles 个原则技能（裁掉 $removed 个）"
  [[ "$kept_workflows" == 19 && "$kept_principles" == 24 ]] || {
    echo "⚠️ 数量与预期（19 + 24）不符，上游结构可能已变化，请检查 $DEST"
  }
  echo "→ 重启 WorkBuddy 使技能加载。日常入口：/poteto-mode <任务描述>"
  echo "→ 说明：poteto-agent 子代理为 Claude Code 专属机制，WorkBuddy 上不安装；主入口照常工作，深层委派由 WorkBuddy 自身能力承担。"
  exit 0
fi

echo "→ 目标：Claude Code 项目级 .claude/（在项目根目录运行）"
echo "→ 拷贝技能与子代理…"
mkdir -p .claude/skills .claude/agents
cp -R "$TMP/pstack/skills/"* .claude/skills/
cp "$TMP/pstack/agents/"*.md .claude/agents/

echo "→ 按白名单裁剪（保留 ${#WORKFLOW[@]} 个工作流技能 + 全部原则技能）…"
removed=0
for d in .claude/skills/*/; do
  n="$(basename "$d")"
  if ! is_kept "$n"; then
    rm -rf ".claude/skills/$n"
    removed=$((removed + 1))
  fi
done
rm -f .claude/agents/comment-sicko.md   # 仅服务于已裁剪的 /no-comments

kept_workflows=0; kept_principles=0
for d in .claude/skills/*/; do
  n="$(basename "$d")"
  if [[ "$n" == principle-* ]]; then kept_principles=$((kept_principles + 1))
  else kept_workflows=$((kept_workflows + 1)); fi
done

echo
echo "✅ 安装完成：$kept_workflows 个工作流技能 + $kept_principles 个原则技能（裁掉 $removed 个），子代理 poteto-agent 就位"
[[ "$kept_workflows" == 19 && "$kept_principles" == 24 ]] || {
  echo "⚠️ 数量与预期（19 + 24）不符，上游结构可能已变化，请检查 .claude/skills/"
}
echo "→ 请重开 Claude Code 会话使技能加载。日常入口：/poteto-mode <任务描述>"
