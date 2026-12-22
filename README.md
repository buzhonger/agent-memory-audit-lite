# Your agent isn't getting dumber. Its memory file is rotting.

This is **not** another memory layer. No vector store, no embeddings,
no recall engine, nothing to install into your stack.

It's governance for the memory file you already load every turn —
the MEMORY.md / rules file that only ever grows. Duplicates, expired
commitments and contradictory rules pile up until the rules that matter
get diluted, and your assistant starts forgetting, repeating mistakes,
and ignoring instructions you know you wrote down.

Field-tested: one audit took a real always-loaded memory file from
**25.1KB → 8.0KB**, zero core loss, original fully backed up and
recoverable. The free lite below is the exact 7-step audit used,
as a pure-Markdown SKILL.md — copy it in, say "audit my memory",
review the diff. Nothing is ever silently deleted.

你的 AI 助手越用越笨、忘事、重复犯错？多半不是模型的问题，
是常驻记忆文件烂了。这不是又一个记忆层（不存储、不检索、不加系统），
是治理你已经在用的那份每轮都加载的记忆：一次审计 25.1KB → 8.0KB，
核心零丢失，原文完整备份，纯 Markdown 零依赖。

**Who this is for:** anyone whose agent has a long-lived memory/rules
file that has grown for weeks. **Who it's not for:** if you want your
agent to store and recall conversations, you want a memory layer
(mem0, claude-mem) — different problem, different tool. This repo
keeps the file you already trust from rotting.

## What's inside / 包含
- `skills/01-memory-audit/SKILL.md` — trigger conditions, 7-step audit flow,
  guardrails, report template, wrong-vs-right example.
  触发条件、七步审计流程、护栏、报告模板、错误/正确对照例。
- `notify/` — unified notifications for multi-account agents (see below).
  多账号 Agent 统一通知免费件（见下）。

## The method in 30 seconds / 方法摘要
1. Back up the original with a timestamp — recoverable before deletable.
2. Sort every entry into 4 tiers: core / watch / conflict / slim.
3. Compress candidates to one line: name + handling + reason. Details go to
   dated notes, retrieved by search, not loaded every turn.
4. Resolve conflicts side by side; newest user statement wins.
5. Protect verbatim sections (unfinished designs) — slimming them loses info.
6. Never silently delete memory. Report the diff.

## Install / 安装
Install with the skills CLI:

```bash
npx skills add buzhonger/agent-memory-audit-lite
```

Or copy `skills/01-memory-audit/` into your custom skills directory, or merge
SKILL.md into your rules file. Then say "整理记忆" / "audit my memory".
Works with any agent that supports SKILL.md or rule files. Pure Markdown.

## New: Unified notifications for multi-account agents / 统一通知
Running several AI accounts but only logged into one? Tasks finish and
approvals stall in the account you're not watching. `notify/` gives every
agent one shared channel to your phone — trigger rules (approvals push first,
quiet hours, no spam), signed titles so you know which account to switch to,
and channel picks by region (WxPusher / ntfy / Bark / Pushover).
Free lite: rule template + multi-channel script, placeholders only.

多个 AI 账号、同一时间只能登一个？任务在 A 账号跑完、审批卡在 B 账号，
消息就沉了。`notify/` 给所有 Agent 一条共同的叫人通道：一条 HTTP 请求推到
手机，署名标清哪个账号。规则模板+多通道脚本免费，密钥自己填占位符。

## Full pack / 完整版
The full system adds task routing, vet-before-install tool discipline,
grill-first requirement checks, weekly self-evolution research, candidate
management and unified notifications — the modules that keep an agent sane
long-term. In preparation; these free modules are the quality sample.
Feedback welcome via Issues — especially where the method broke for you.

## China digital services / 中国本地数字服务
China-based. I help overseas folks with China-related digital tasks:
Chinese research, platform info checks (1688/Taobao supplier shortlisting),
translation & localization, and messaging suppliers in Chinese to confirm
pricing/specs before you commit. Digital only — no physical QC, freight,
or payments. Details: https://dev.to/buzhonger/need-something-checked-in-china-i-do-the-digital-part-9ik
Reach me via GitHub Issues or X @ChinaDeskAI.
