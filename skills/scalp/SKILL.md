---
name: scalp
description: Local smart contract audit checklist with Slither and Foundry forks; the operator gate overrides.
---

# GATE
Passive reading / local fork only for this skill. Live contract interaction is never part of scalp; any separate live test still requires explicit official scope permission for the exact method and asset, operator-owned accounts/data, non-destructive minimal proof, and stopping once proven. No mainnet transactions, submission, fees, or disclosure. Mocks are for falsification only; a real PoC without mocks is what advances. Screen known issues/audits/upstream first, duplicate-check before READY.
# Tools
- Foundry: forge test --fork-url <rpc> (local fork only)
- Aderyn retired Nov 2026, do not install.
# Pattern checklist
Reentrancy, access control, oracle/price manipulation, upgradeability/proxy, rounding/decimals, signature replay, bridge messages, liquidation, governance, MEV/sandwich, gas DoS, accounting invariants.
# Closeout
Artifact hashes, explicit status, NOT RUN written out, labels bounded by evidence scope.

# Adopted: DeFi checklist per protocol type
For each type, name the accounting invariant, who can break it, and model the
money flow (shares, liquidation PnL) before rating severity.
- Lending: oracle integrity, liquidation math, bad-debt paths.
- AMM/DEX: pool invariant, fee accounting, hook callbacks.
- Perps: funding, mark price, liquidation PnL.
- Vaults/ERC-4626: share inflation, donation attacks, rounding direction.
- Bridges/MPC: message proof, signer set, replay across chains.
- Restaking, options/prediction markets, Safe modules: who can move funds
  without the owner, and under what timelock.
Pattern paraphrased from mariano-aguero/solidity-security-audit-skill (MIT).

# Adopted: non-EVM checklist
- Solana: arbitrary CPI, PDA seed/bump validation, missing signer or
  ownership checks, sysvar/account spoofing, account data not revalidated
  after CPI.
- Cairo/Starknet: felt252 arithmetic overflow, L1/L2 message validation,
  address conversion, signature replay.
- Cosmos: consensus-critical panics and halts, state divergence, IBC packet
  validation, module account permissions.
- TON: integer-as-boolean, fake jetton contracts, unchecked forward amount
  and gas, bounce handling.
Checklist paraphrased from trailofbits/skills non-EVM material (CC-BY-SA-4.0).

# Adopted: signing payload anatomy (SIWE / Permit)
Dissect the exact payload being signed: domain and origin, chainId, nonce,
expiry or deadline, spender and value (Permit/Permit2), domain separator.
Cover EIP-4361 (SIWE), ERC-2612, Permit2, approve/setApprovalForAll,
EIP-3009, EIP-7702 delegation, Seaport, eth_sign, ERC-1271. A finding counts
only when a local proof shows a third party can relay or abuse the signature,
or replay it across origin or chain. Pattern paraphrased from
fennih/hunterkit (MIT); primary sources EIP-4361 and ERC-2612.
