---
name: scalp
description: Checklist audit smart contract lokal untuk tim operator, Slither dan Foundry fork, operator gate menang.
---

# GATE
Baca pasif/local fork saja. Tanpa mainnet tx, submit, fee, disclosure. Mock hanya falsifikasi, PoC nyata tanpa mock naik kelas. Known/audit/upstream disaring dulu, duplicate-check sebelum READY.
# Tool
- Foundry: forge test --fork-url <rpc> (local fork saja)
- Aderyn retired Nov 2026, jangan install.
# Checklist pola
Reentrancy, access control, oracle/manipulasi harga, upgradeability/proxy, rounding/desimal, signature replay, bridge message, liquidation, governance, MEV/sandwich, DoS gas, invariant akuntansi.
# Closeout
Hash artefak, status eksplisit, NOT RUN ditulis, label dibatasi cakupan bukti.
