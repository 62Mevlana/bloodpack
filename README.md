```
██████╗ ██╗      ██████╗  ██████╗ ██████╗ ██████╗  █████╗  ██████╗██╗  ██╗
██╔══██╗██║     ██╔═══██╗██╔═══██╗██╔══██╗██╔══██╗██╔══██╗██╔════╝██║ ██╔╝
██████╔╝██║     ██║   ██║██║   ██║██║  ██║██████╔╝███████║██║     █████╔╝
██╔══██╗██║     ██║   ██║██║   ██║██║  ██║██╔═══╝ ██╔══██║██║     ██╔═██╗
██████╔╝███████╗╚██████╔╝╚██████╔╝██████╔╝██║     ██║  ██║╚██████╗██║  ██╗
╚═════╝ ╚══════╝ ╚═════╝  ╚═════╝ ╚═════╝ ╚═╝     ╚═╝  ╚═╝ ╚═════╝╚═╝  ╚═╝
        >>  A G E N T   S K I L L   P A C K   F O R   B U G   B O U N T Y  <<
```

# 🩸 bloodpack

> **Hunt like a predator. Report like a professional. Never cross the line.**

`bloodpack` is a skill pack and slash-command arsenal for **cybersecurity bug bounty hunting with AI agents**. Drop it into any CLI harness that reads `SKILL.md` files and markdown commands — Muse, Codex, and friends — and your agent stops wandering and starts hunting with discipline: verified scope, default-local proof, honest verdicts.

The names are savage. The gates are more savage.

---

## 🔧 Setup — adapt before you hunt

bloodpack ships prompts, not infrastructure. The skills contain `YOUR_*`
placeholders pointing at the operator's own controller, helpers, browser
profiles, and accounts — none of which are included. Before the first hunt:

1. Copy `commands/` and `skills/` into your harness working copy.
2. `cp bloodpack.config.example bloodpack.config`, edit it, source it.
3. Read [ADAPTATION.md](ADAPTATION.md): every placeholder mapped, setup
   order, controller/helper substitutes, and the honest limits.
4. Run `scripts/guardrail-check.sh /path/to/working-copy` — it must exit 0.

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

The phase skills are adapted from [mdpsec/bug-bounty-hunting-prompts](https://github.com/mdpsec/bug-bounty-hunting-prompts) (MIT, legacy/frozen), each carrying an operator-gate header that always overrides the skill body.

Adopted patterns are paraphrased in our own words, never copied, with sources credited in each skill: EV program selection (tinmarino/vimfiles, MIT), variant analysis, differential review, entry-point tracing and non-EVM checklists (trailofbits/skills, CC-BY-SA-4.0), coverage ledger (cloudflare/security-audit-skill, MIT), six-gate falsification (riomulyadi/bug-slop and donirmdhn42/exploit-researcher, MIT), authorization oracle and signing anatomy (fennih/hunterkit, MIT), severity calibration (bugcrowd/vulnerability-rating-taxonomy, Apache-2.0), WSTG/ASVS/CheatSheet taxonomy (OWASP, CC-BY-SA 4.0), SCSVS IDs (ComposableSecurity, CC BY-SA 4.0), DeFi per-protocol checklist (mariano-aguero/solidity-security-audit-skill, MIT), deployed-source verification (caballian/evm-security-hunter, MIT), SaaS/BaaS checklist (ApikurRahamanMolla/software-security-guard, MIT), do-not-submit filter (elementalsouls/Claude-BugHunter, shaniidev/bug-reaper, MIT). The pattern set was reviewed via aldi-pranata/bug-bounty-hunt-skill (no license; paraphrased only, no text copied).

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
