---
name: pstack-essentials
description: Install and teach pstack (Poteto/Lauren Tan's rigorous AI-engineering skill pack) trimmed for non-programmers, on Claude Code or Tencent WorkBuddy. Use when the user mentions pstack, poteto, 土豆姐技能包, or WorkBuddy 技能; wants to install, update, or clean up pstack; asks what /poteto-mode or any pstack command does; wants their AI to work more rigorously (verify before claiming done, sharpen prompts before delegating, layered docs, decision trails); or wants AI decisions to follow their own principles and goals — even if they never say "pstack" and just say "帮我装那个土豆姐的技能包"、"让 AI 干活靠谱点"、"为什么 AI 老理解歪我的意思". Covers scripted install (19 workflow skills + 24 principles), command lookup and teaching, and the principles/goals/empirical-research decision framework.
---

# pstack 精华版（非编程人员）

pstack 是 Meta / Netflix / Cursor 工程师、React 核心团队成员 Lauren Tan（poteto）开源的 AI 工作纪律技能库。本技能把它装进用户的 agent 工具（支持 Claude Code 与腾讯 WorkBuddy），并裁剪为非编程工作真正用得上的子集：**19 个工作流技能 + 24 条工程原则**（Claude Code 上另有 1 个后台子代理）。**裁剪结果已随本包内置（`pstack/` 目录），安装为纯本地拷贝——零网络依赖、无需 git，也不依赖上游仓库的可用性。**

裁剪逻辑：原版 60 个技能约三分之二是代码工程专用（修 bug、性能调优、代码验证）。留下的部分覆盖四类非编程高频场景——把需求想清（sharpen / reframe / in-your-own-words）、把话写好（technical-writing / unslop / bro）、把进度接住（ketchup / recall / show-me-your-work）、把经验留住（reflect）。

## 何时使用本技能

- 用户想安装、更新或卸载 pstack（无论是否提到"非编程版"）
- 用户问某个 pstack 命令的用法（`/poteto-mode`、`/sharpen`、`/ketchup` 等）
- 用户抱怨 AI 理解歪需求、产出水、不敢放心让 AI 自主干活
- 用户想按自己的品味让 AI 做决策（原则 / 目标 / 实证三件套）

## 安装流程

支持两种宿主，先确认用户用的是哪种，路径与生效方式不同：

| 宿主 | 安装位置 | 子代理 | 生效方式 |
|---|---|---|---|
| Claude Code | 项目级 `.claude/skills/`（在项目根目录运行脚本） | `poteto-agent` 一并安装 | 重开 Claude Code 会话 |
| 腾讯 WorkBuddy | 全局 `~/.workbuddy/skills/` | 无此机制，不安装 | 重启 WorkBuddy |

**第 1 步：运行安装脚本**

```bash
# Claude Code（在目标项目根目录）：
bash "<本技能目录>/scripts/install.sh"

# WorkBuddy（任意目录）：
bash "<本技能目录>/scripts/install.sh" --workbuddy
```

脚本把本包 `pstack/` 目录内置的技能副本拷入宿主对应位置并核对数量。内容随包分发：安装不需要网络与 git，版本即本包版本。副本的来源与许可见包内 `NOTICE.md`。

WorkBuddy 的替代装法（用户不想跑脚本时）：直接在本技能目录打 ZIP，WorkBuddy 技能面板「添加技能 → 上传技能」拖入即可——但上传的是本技能包本身，pstack 各技能仍需执行脚本安装。

**第 2 步：验证安装**

```bash
# Claude Code：
ls .claude/skills | grep -vc '^principle-'   # 期望 19（工作流技能）
ls .claude/skills | grep -c '^principle-'    # 期望 24（原则技能）
ls .claude/agents                            # 期望仅 poteto-agent.md

# WorkBuddy：
ls ~/.workbuddy/skills | grep -vc '^principle-'   # 期望 19
ls ~/.workbuddy/skills | grep -c '^principle-'    # 期望 24
```

数字对不上时读脚本输出定位；典型失败原因是技能包副本不完整（如手动下载 ZIP 时漏了 `pstack/` 目录），补齐副本后重跑。

**第 3 步：提示生效条件**

新技能需**重启宿主**（Claude Code 重开会话 / WorkBuddy 重启应用）才加载。装完务必提醒这一句，否则用户会以为装失败了。

**WorkBuddy 宿主的已知差异**：无 `.claude/agents/` 子代理机制，`poteto-agent` 不安装。`/poteto-mode` 主流程照常工作；它脚本中涉及"派出子代理"的步骤退化为 WorkBuddy 自身能力执行（顺序处理或多任务由宿主调度），对非编程用户的使用体验无实质影响。

## 使用教学（安装完成后向用户介绍）

日常只需两种用法，先教第一种：

**主入口**——任何非琐碎任务都在开头加 `/poteto-mode`：

```
/poteto-mode 帮我把这份会议记录整理成一页纪要，要点前置，待拍板事项单列
```

它会自动匹配打法、按步骤调用其他技能与子代理、收尾时用真实产物验证而不是口头报告。其余技能按需被它调用，用户无需记忆。

**单点直用**——只想用某个能力时单独敲。高频命令速查表和示例在 `references/commands.md`，教学时按用户当前任务挑相关的讲两三个即可，不要整表灌输（认知负担越大，越可能弃用）。

两条使用纪律值得转告用户：

1. 这些技能全部**手动触发**（敲命令才激活），装着不会自动干预——担心"装一堆东西失控"的用户可以放心
2. 忘了用哪个就敲 `/poteto-help`，它会反问意图并直接递出该敲的命令

## 进阶：让 AI 按用户的品味做决策

Lauren Tan 在 2026-12 的推文（271 万浏览）中提出：普通人只需要三个基础技能——定原则、定目标、拿实证检验新想法——积累够了 AI 就能按你的品味自主决策。完整心法与两份现成模板（`PRINCIPLES.md`、`GOALS.md`）在 `references/decision-framework.md`。

当用户表达"AI 老是不合我意"、"想让它自己拿主意但又怕跑偏"时，读取该文件并带用户落地：`PRINCIPLES.md` 与 `GOALS.md` 两份文件放进项目根目录（WorkBuddy 用户放在其工作区根目录）。然后给 AI 立一条自检规则——宿主支持项目规则文件的（如 Claude Code 的 CLAUDE.md），在里面加一句"任何产出先对照这两份文件自检"；不支持的项目级规则的宿主，把这两份文件的路径告知 AI 并要求它任何产出先对照自检。不需要编程。

## 维护

- **用户侧更新**：获取本包新版本后重跑安装脚本即可，脚本以新副本覆盖宿主技能
- **维护者同步上游**：跑 `scripts/sync-upstream.sh`（从镜像仓拉取、按白名单裁剪、同步上游 LICENSE），diff 确认后发新 release
- **恢复单个未收录技能**：见 `NOTICE.md` 的上游地址，从上游拷回对应目录，重启宿主生效
- **卸载**：Claude Code 删除项目的 `.claude/skills/` 与 `.claude/agents/`；WorkBuddy 删除 `~/.workbuddy/skills/` 下由本脚本安装的技能目录。均无残留

## 溯源与许可

- 原版：`github.com/cursor/plugins/pstack`（Lauren Tan 维护）；本包 `pstack/` 目录为其副本（经裁剪），来源与再分发许可见 `NOTICE.md` 与随附的 `pstack/LICENSE`
- 原安装源（自包含后已不再需要）：`github.com/backnotprop/pstack`（与上游同步的独立镜像，MIT 许可）
- 三件套理念出处：poteto 于 2026-12 发布的推文；其原版技能未公开发布，本技能中的落地方法为独立实现
