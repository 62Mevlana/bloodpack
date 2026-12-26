---
name: gatekeeper
description: Scope and gate check before going in
---

# /gatekeeper — Scope and gate check before going in

Read and follow the skill `skills/gatekeeper/SKILL.md` (plus `skills/bloodpack-core/SKILL.md` for the overall workflow), then run the following task on the target the operator names.

Verify scope, rules, severity, fees, KYC, and prohibitions from the official program page before any testing. Output: a program profile and a go/park decision per asset.

## Gate (non-negotiable)

- Official program scope only. Anything outside verified scope is out of bounds, even if related or reachable.
- Local testing only: local models, unit/fuzz/invariant tests, local forks. No mainnet transactions, signing, or deploys.
- No auto-submit, no submission fees or deposits, no public disclosure, no external contact without the operator's separate explicit decision.
- No production scanning, no logging into targets, no accessing other people's data.
- Reports are the human hunter's own original work. The agent helps research, verify facts, structure, and review drafts; it does not produce paste-ready reports to submit as the hunter's own, and never disguises authorship.
- Credentials and secrets (passwords, tokens, cookies, API keys, TOTP seeds, recovery codes, seed phrases, private keys) never go into chat, files, archives, logs, screenshots, or reports. Reference only the operator vault entry name, never its value; disposable test accounts are recreated by the operator or triage.
- "Stop" means stop immediately.
