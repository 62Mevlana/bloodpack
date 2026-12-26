---
name: ghostwalk
description: Browser walk of official pages
---

# /ghostwalk — Browser walk of official pages

Read and follow the skill `skills/ghostwalk/SKILL.md` (plus `skills/bloodpack-core/SKILL.md` for the overall workflow), then run the following task on the target the operator names.

Read official program pages and documentation through a headless browser, respecting robots. Read-only by default: no login or credentials unless the official scope/rules explicitly permit authenticated testing on that exact asset. Output: scope/rules quotes with source and date, plus the exact live-testing permission or its absence.

## Gate (non-negotiable)

- Official program scope only. Anything outside verified scope is out of bounds, even if related or reachable.
- Default to local/passive work. Live testing—including production requests, automated probing/scanning, login, account creation, uploads, state-changing actions, and live reproduction—is allowed only when the official program scope/rules explicitly permit that exact method on that exact asset. Use only operator-owned accounts/data, keep it non-destructive and minimal, and stop as soon as the point is proven. Silence or ambiguity means not allowed: record `NOT RUN`/`BLOCKED` and use local or existing evidence. Never access other people's data. No mainnet transactions, signing, or deploys.
- No auto-submit, no submission fees or deposits, no public disclosure, no external contact without the operator's separate explicit decision.
- Reports are the human hunter's own original work. The agent helps research, verify facts, structure, and review drafts; it does not produce paste-ready reports to submit as the hunter's own, and never disguises authorship.
- Credentials and secrets (passwords, tokens, cookies, API keys, TOTP seeds, recovery codes, seed phrases, private keys) never go into chat, files, archives, logs, screenshots, or reports. Reference only the operator vault entry name, never its value; disposable test accounts are recreated by the operator or triage.
- "Stop" means stop immediately.
