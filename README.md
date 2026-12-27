<p align="center">
  <img src="assets/banner.svg" alt="BLOODPACK — Hunt like a predator." width="100%">
</p>

# 🩸 bloodpack

> **Hunt like a predator. Report like a professional. Never cross the line.**

`bloodpack` is a skill pack and slash-command arsenal for **cybersecurity bug bounty hunting with AI agents**. Drop it into any CLI harness that reads `SKILL.md` files and markdown commands and your agent stops wandering and starts hunting with discipline: verified scope, default-local proof, honest verdicts.

---

## 🔧 Setup — adapt before you hunt

bloodpack ships prompts, not infrastructure. The skills contain `YOUR_*`
placeholders pointing at the operator's own controller, helpers, browser
profiles, and accounts — none of which are included. Before the first hunt:

1. Copy `commands/` and `skills/` into your harness working copy.
2. `cp bloodpack.config.example bloodpack.config`, edit it, source it.
3. Read [ADAPTATION.md](ADAPTATION.md): every placeholder mapped, setup
   order, controller/helper substitutes, and the honest limits.
4. With your config sourced (or `--config /path/to/bloodpack.config`), run `scripts/guardrail-check.sh /path/to/working-copy` — it must exit 0.

Honest limit, up front: **scope enforcement in this pack is procedural**
(gate text in prompts), not technical. No sandbox, egress allowlist, or
approval controller ships here; your own controller has to enforce scope
technically if you want that guarantee. The guardrail check is a static
lint, not a proof of agent behavior.

---

## ⚔️ The Arsenal — 11 Slash Commands

Copy `commands/` into your harness command directory (e.g. `.claude/commands/`, `.agents/commands/`) and `skills/` into its skill directory.

| Command | What it does | Skill |
|---|---|---|
| `/preyvalue` | Weighs the prey first. Expected-value program selection: scored candidates, GO / TIMEBOX with a written kill criterion / NO-GO. |
| `/bloodhound` | Sniffs the perimeter. Maps in-scope assets, attack surface, and the coverage matrix before a single claw comes out. | `bloodhound` |
| `/gatekeeper` | Reads the law of the land. Verifies scope, rules, severity, fees, and bans from the official program page — nothing moves until it nods. | `gatekeeper` |
| `/sharpen` | Hones the hypotheses. Known issues, audits, and upstream fixes get filtered out; only worthy prey survives triage. | `sharpen` |
| `/bloodstrike` | The kill cluster. Deep-dives one in-scope cluster, local by default and live only where official scope explicitly permits the method. | `bloodstrike` |
| `/forgeproof` | Forges evidence in fire. Default-local proof of concept, no mocks, repeatable, hashed, with claim limits stated cold. | `forgeproof` |
| `/dupecheck` | Checks the graveyard. Known issues, public audits, prior reports — so you never submit a corpse someone else already buried. | `dupecheck` |
| `/verdict` | Judge, jury, executioner. Attacks your own candidate independently: VERIFIED, LEAD, PARKED, or DISCARDED. | `verdict` |
| `/scalp` | Takes the contract's scalp. Local smart-contract audit: Slither, Foundry fork tests, pattern checklist. | `scalp` |
| `/ghostwalk` | Walks official pages unseen. Read-only by default, robots respected, no login unless official scope explicitly permits authenticated testing — scope quoted with source and date. | `ghostwalk` |
| `/closecoffin` | Nails the coffin shut. Explicit status, hashed artifacts, NOT RUN written plainly, coverage matrix updated. | `closecoffin` |

## 🐺 Example Hunt — One Program, Start to Finish

Say you want to hunt the ENS program on Immunefi. Open your harness and
type these prompts one at a time, in order. Read each output before firing
the next command — if a step says NO-GO, BLOCKED, or DISCARDED, believe it
and stop there. Swap `ENS` for your own program; the flow stays the same.

1. **Is it even worth it?**
   ```
   /preyvalue ENS on Immunefi — score the reward, fee, KYC, competition, and freshness. Give me GO, TIMEBOX with a written kill criterion, or NO-GO.
   ```
2. **Read the law before touching anything.**
   ```
   /gatekeeper ENS — read the official Immunefi program page and quote the scope, rules, fees, and bans with source and date. Nothing outside verified scope moves.
   ```
3. **Walk the official pages, read-only.**
   ```
   /ghostwalk the official ENS program page from the gatekeeper step — read-only, robots respected, no login. Quote anything that changes scope or rules.
   ```
4. **Map the prey.**
   ```
   /bloodhound ENS — map only the verified in-scope assets and attack surface, and start the coverage matrix. No probing, just recon.
   ```
5. **Sharpen before you strike.**
   ```
   /sharpen ENS — filter out known issues, public audits, and upstream fixes, then rank the surviving hypotheses by impact and testability.
   ```
6. **Deep-dive one cluster, local by default.**
   ```
   /bloodstrike ENS — take the top-ranked cluster and tear it apart locally. Live testing only if the official scope explicitly permits that exact method on that exact asset.
   ```
7. **Contracts in the cluster? Scalp them locally.** Skip this step for pure web targets.
   ```
   /scalp ENS — run a local smart-contract audit on the in-scope contracts: Slither, Foundry fork tests, pattern checklist. No mainnet transactions, signing, or deploys.
   ```
8. **Forge the proof.**
   ```
   /forgeproof ENS — build a repeatable local proof of concept for the candidate, no mocks, artifacts hashed, claim limits stated plainly.
   ```
9. **Check the graveyard before you celebrate.**
   ```
   /dupecheck ENS — check known issues, public audits, and prior public reports for anything matching this candidate.
   ```
10. **Let the verdict try to kill it.**
    ```
    /verdict ENS — attack this candidate independently and call it: VERIFIED, LEAD, PARKED, or DISCARDED, with reasons.
    ```
11. **Close the coffin.**
    ```
    /closecoffin ENS — write the explicit final status, hash the artifacts, mark anything NOT RUN plainly, and update the coverage matrix. Do not submit anything.
    ```

That's the whole hunt. Submitting is still your call, in your own words —
bloodpack never auto-submits, pays fees, or discloses anything for you.

---

## 🧠 The Skills

| Skill | Path |
|---|---|
| `bloodpack-core` | `skills/bloodpack-core/SKILL.md` |
| `preyvalue` | `skills/preyvalue/SKILL.md` |
| `bloodhound` | `skills/bloodhound/SKILL.md` |
| `gatekeeper` | `skills/gatekeeper/SKILL.md` |
| `sharpen` | `skills/sharpen/SKILL.md` |
| `bloodstrike` | `skills/bloodstrike/SKILL.md` |
| `forgeproof` | `skills/forgeproof/SKILL.md` |
| `dupecheck` | `skills/dupecheck/SKILL.md` |
| `verdict` | `skills/verdict/SKILL.md` |
| `scalp` | `skills/scalp/SKILL.md` |
| `ghostwalk` | `skills/ghostwalk/SKILL.md` |
| `closecoffin` | `skills/closecoffin/SKILL.md` |

Each phase skill carries an operator-gate header that always overrides the skill body.

---

## 🛡️ The Gate — Non-Negotiable

Style ends here. These rules do not bend, for any command, any agent, any target:

- **Official program scope only.** Anything outside verified scope is out of bounds, even if related or reachable from an in-scope asset.
- **Default local/passive; live only by explicit scope.** Default to local/passive work. Live testing—including production requests, automated probing/scanning, login, account creation, uploads, state-changing actions, and live reproduction—is allowed only when the official program scope/rules explicitly permit that exact method on that exact asset. Use only operator-owned accounts/data, keep it non-destructive and minimal, and stop as soon as the point is proven. Silence or ambiguity means not allowed: record `NOT RUN`/`BLOCKED` and use local or existing evidence. Never access other people's data. No mainnet transactions, signing, or deploys.
- **No auto-submit.** No submission fees or deposits, no public disclosure, no external contact without the operator's separate explicit decision.
- **Reports are the human hunter's own original work.** The agent helps research, verify facts, structure, and review drafts; it does not produce paste-ready reports to submit as the hunter's own, and never disguises authorship.
- **Secrets stay offline.** Seed phrases, private keys, passwords, and API keys never go into chat, files, or forms.
- **"Stop" means stop immediately.**

A skill is a method, not an authorization. The operator decides the target, the fee, and the submit — always. These rules are enforced procedurally, by prompt text and operator review; see [ADAPTATION.md](ADAPTATION.md) for what technical enforcement would require.

## 📜 License

MIT. See `LICENSE`.
