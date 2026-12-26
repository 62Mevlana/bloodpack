---
name: bloodhound
description: Recon dan pemetaan target
---

# /bloodhound — Recon dan pemetaan target

Baca dan ikuti skill `skills/bloodhound/SKILL.md` (juga `skills/bloodpack-core/SKILL.md` untuk workflow keseluruhan), lalu jalankan tugas berikut pada target yang operator sebutkan.

Petakan aset in-scope, permukaan serangan, dan coverage matrix. Output: daftar aset terverifikasi dari halaman resmi program, hipotesis awal teranking, dan yang belum tersentuh.

## Gate (non-negotiable)

- Official program scope only. Anything outside verified scope is out of bounds, even if related or reachable.
- Local testing only: local models, unit/fuzz/invariant tests, local forks. No mainnet transactions, signing, or deploys.
- No auto-submit, no submission fees or deposits, no public disclosure, no external contact without the operator's separate explicit decision.
- No production scanning, no logging into targets, no accessing other people's data.
- Reports are the human hunter's own original work. The agent helps research, verify facts, structure, and review drafts; it does not produce paste-ready reports to submit as the hunter's own, and never disguises authorship.
- Secrets, seed phrases, private keys, passwords, and API keys never go into chat, files, or forms.
- "Stop" means stop immediately.
