---
name: scalp
description: Local smart contract audit checklist with Slither and Foundry forks; the operator gate overrides.
---

# GATE
Passive reading / local fork only. No mainnet transactions, submission, fees, or disclosure. Mocks are for falsification only; a real PoC without mocks is what advances. Screen known issues/audits/upstream first, duplicate-check before READY.
# Tools
- Foundry: forge test --fork-url <rpc> (local fork only)
- Aderyn retired Nov 2026, do not install.
# Pattern checklist
Reentrancy, access control, oracle/price manipulation, upgradeability/proxy, rounding/decimals, signature replay, bridge messages, liquidation, governance, MEV/sandwich, gas DoS, accounting invariants.
# Closeout
Artifact hashes, explicit status, NOT RUN written out, labels bounded by evidence scope.
