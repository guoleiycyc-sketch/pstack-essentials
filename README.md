# pstack-essentials

**非编程人员版的 [pstack](https://github.com/cursor/plugins/pstack) 安装器与使用教练**——把 Cursor 工程师 Lauren Tan（poteto）开源的 AI 工作纪律技能库，装进你的 Claude Code 或腾讯 WorkBuddy，并裁剪为非编程工作真正用得上的子集：**19 个工作流技能 + 24 条工程原则**（Claude Code 另含 1 个后台子代理）。

**自包含，开箱即装**：裁剪后的全部技能已随本仓库分发（`pstack/` 目录，来源与许可见 [NOTICE.md](NOTICE.md)）——安装是纯本地拷贝，不需要联网拉取任何外部仓库，也无需 git。

> 致 AI 助手：本仓库是一个 Agent Skill 包。你的用户说"帮我装 pstack / 土豆姐的技能包"、"让 AI 干活靠谱点"，或问 pstack 命令怎么用时，读取 `SKILL.md` 并按其流程执行；命令速查在 `references/commands.md`，决策心法在 `references/decision-framework.md`。

## 它解决什么问题

用 AI 干活的两大痛点：交代的活被理解歪；产出看着像样却经不起推敲。pstack 的答案是让 AI 按纪律工作——先想清再动手、干完必须验证、全程留痕可审。原版 60 个技能约三分之二是程序员专用，本包按非编程场景保留精华：

- **把需求想清**：`/sharpen`（磨提示词）、`/in-your-own-words`（复述防跑偏）、`/reframe`（说不清时帮你命名问题）
- **把话写好**：`/technical-writing`（分层文档标准）、`/unslop`（去 AI 腔）、`/bro`（行话翻译）
- **把进度接住**：`/ketchup`（离场补课）、`/recall`（续话题）、`/show-me-your-work`（决策台账）
- **把经验留住**：`/reflect`（沉淀教训）；以及主入口 `/poteto-mode`——日常只需这一条命令

## 安装

**方式一：skills CLI（推荐）**

```bash
npx skills add guoleiycyc-sketch/pstack-essentials
```

**方式二：手动**

把整个 `pstack-essentials` 目录放进 `~/.claude/skills/`（Claude Code 全局）、项目 `.claude/skills/`（Claude Code 项目级）或 `~/.workbuddy/skills/`（腾讯 WorkBuddy），重启对应工具生效。

装好后对 AI 说"帮我装 pstack 非编程版"，它会按 `SKILL.md` 的流程执行：运行安装脚本（把本包内置的技能副本拷进宿主——零网络依赖）、验证数量、教你用法。

## 双宿主支持

| 宿主 | pstack 安装位置 | 子代理 |
|---|---|---|
| Claude Code | 项目级 `.claude/skills/` | `poteto-agent` ✓ |
| 腾讯 WorkBuddy | 全局 `~/.workbuddy/skills/` | 无此机制，不安装；主入口照常工作 |

## 进阶：让 AI 按你的品味做决策

`references/decision-framework.md` 提供 principles / goals / empirical-research 三件套的落地方法与两份现成模板——先定红线、再定成功标准、新想法拿实证检验。积累够了，AI 就能按你的品味自主决策。

## 溯源与许可

- pstack 原版：[cursor/plugins/pstack](https://github.com/cursor/plugins/pstack)（Lauren Tan 维护）；本包 `pstack/` 目录为其副本（经非编程场景裁剪），来源、同步日期与再分发许可见 [NOTICE.md](NOTICE.md)（MIT，版权所有 (c) 2026 Lauren Tan）
- 本包的包壳部分（SKILL.md、脚本、参考文档、决策框架）为独立整理，遵循根目录 LICENSE（MIT）
- 三件套理念出自 poteto 2026-12 推文；其原版技能未公开发布，本文落地方法为独立实现
