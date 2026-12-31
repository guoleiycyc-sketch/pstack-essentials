#!/usr/bin/env bash
# sync-upstream.sh — 维护者专用：从上游镜像重新同步 pstack/ vendored 副本
# 拉取 backnotprop/pstack 最新内容，按白名单裁剪后覆盖本仓 pstack/ 目录，
# 并同步上游 LICENSE。运行后人工 diff 确认再提交。
set -euo pipefail

REPO="https://github.com/backnotprop/pstack"
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

WORKFLOW=(
  poteto-mode poteto-help
  in-your-own-words sharpen reframe
  how why teach recall ketchup
  arena swarm
  unslop bro technical-writing
  reflect show-me-your-work figure-it-out automate-me
)

command -v git >/dev/null 2>&1 || { echo "错误：需要 git"; exit 1; }

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

echo "→ 浅克隆上游镜像…"
git clone --depth 1 --quiet "$REPO" "$TMP/pstack"

echo "→ 裁剪并覆盖 $ROOT/pstack/skills/ …"
rm -rf "$ROOT/pstack/skills"
mkdir -p "$ROOT/pstack/skills" "$ROOT/pstack/agents"
cp -R "$TMP/pstack/skills/"* "$ROOT/pstack/skills/"
for d in "$ROOT/pstack/skills"/*/; do
  n="$(basename "$d")"
  if [[ "$n" != principle-* ]]; then
    keep=0
    for w in "${WORKFLOW[@]}"; do [[ "$w" == "$n" ]] && keep=1; done
    [ "$keep" == 1 ] || rm -rf "$d"
  fi
done
cp "$TMP/pstack/agents/poteto-agent.md" "$ROOT/pstack/agents/"
cp "$TMP/pstack/LICENSE" "$ROOT/pstack/LICENSE"

w=$(ls "$ROOT/pstack/skills" | grep -vc '^principle-')
p=$(ls "$ROOT/pstack/skills" | grep -c '^principle-')
echo "✅ 同步完成：$w 个工作流技能 + $p 个原则技能（预期 19 + 24）"
echo "→ 请 git diff 人工确认上游无意外变更后提交，并发新版本 release。"
