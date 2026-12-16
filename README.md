# Agent Memory Audit (Free Lite) — 记忆审计精简 · 免费版

Your AI assistant gets dumber the more you use it? It's probably not the model.
It's your always-loaded memory file: duplicates, expired commitments and
contradictory rules diluting every rule that matters.

Field-tested result: one audit took a real memory file from **25.1KB → 8.0KB**,
zero core loss, original fully backed up and recoverable.

你的 AI 助手越用越笨、忘事、重复犯错？多半不是模型的问题，是常驻记忆臃肿了。
实测：一次审计把常驻记忆从 25.1KB 精简到 8.0KB，核心零丢失，原文完整备份。

## What's inside / 包含
- `skills/01-memory-audit/SKILL.md` — trigger conditions, 7-step audit flow,
  guardrails, report template, wrong-vs-right example.
  触发条件、七步审计流程、护栏、报告模板、错误/正确对照例。

## The method in 30 seconds / 方法摘要
1. Back up the original with a timestamp — recoverable before deletable.
2. Sort every entry into 4 tiers: core / watch / conflict / slim.
3. Compress candidates to one line: name + handling + reason. Details go to
   dated notes, retrieved by search, not loaded every turn.
4. Resolve conflicts side by side; newest user statement wins.
5. Protect verbatim sections (unfinished designs) — slimming them loses info.
6. Never silently delete memory. Report the diff.

## Install / 安装
Copy `skills/01-memory-audit/` into your custom skills directory, or merge
SKILL.md into your rules file. Then say "整理记忆" / "audit my memory".
Works with any agent that supports SKILL.md or rule files. Pure Markdown.

## Full pack / 完整版
The full system adds task routing, vet-before-install tool discipline,
grill-first requirement checks, weekly self-evolution research and candidate
management — the other five modules that keep an agent sane long-term.
In preparation; this free module is the quality sample. Feedback welcome
via Issues — especially where the method broke for you.
