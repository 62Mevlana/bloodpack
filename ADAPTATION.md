# ADAPTATION — making bloodpack run on your infrastructure

bloodpack ships prompts, not infrastructure. This repo does not include a
controller, helper binaries, browser fleet, proxies, inboxes, or notification
plumbing. What you get is the method and the gates; what you must supply is
everything the placeholders point at.

Read this file before the first hunt. Skipping it is how an agent ends up
inventing paths, helpers, and accounts mid-run.

## Honest limits — read first

- **Scope enforcement here is procedural, not technical.** The gate lives in
  prompt text (`commands/*.md`, `skills/bloodpack-core/SKILL.md`, and the
  override header in each phase skill). Nothing in this repo sandboxes the
  agent, allowlists network egress, blocks a tool call, or stops a model
  that decides to ignore instructions. A model can misread scope; prompt
  text reduces that risk, it does not eliminate it.
- **There is no controller.** No dispatcher, scheduler, lease manager,
  approval queue, or audit log ships here. If you want technical
  enforcement — scope allowlist checked at load time, egress restricted to
  in-scope hosts, submit/fee/disclosure actions behind a human approval,
  secret redaction on saved evidence, an inspectable run log — your own
  controller has to provide it. Until then, enforcement is the operator
  reading artifacts and the agent following the gate.
- **`scripts/guardrail-check.sh` is a static lint, not a proof.** It checks
  that `$YOUR_*` references are provisioned via your sourced config or
  config file and literal `<YOUR_*>` text was replaced, that gate text is
  still present, that no obvious secret value or credential-storage
  instruction crept in, and that this file exists. It cannot prove an
  agent will behave.
- **Live testing is conditional, never assumed.** Default to local/passive
  work. Production requests, automated probing/scanning, login, account
  creation, uploads, state-changing actions, and live reproduction require
  explicit permission in the official program scope/rules for that exact
  method and asset, operator-owned accounts/data only, non-destructive
  minimal proof, and stopping once proven. Silence or ambiguity means not
  allowed. Some phase skills assume authenticated live-testing
  infrastructure; if the program does not
  explicitly permit the method, or you have not provisioned the helper,
  that phase is `NOT RUN` or `BLOCKED` — never improvised against
  production.

## Placeholder forms

Two forms appear in `commands/` and `skills/` (661 occurrences at the time
of writing):

1. `$YOUR_NAME` / `${YOUR_NAME}` — an environment variable. Set it in your
   config (see below) and source the config before launching the harness.
2. `<YOUR_NAME>` — literal text to replace in your working copy with the
   real provider/tool name (for example `<YOUR_PROXY_PROVIDER>` becomes the
   name of the proxy provider you actually use, or the sentence is deleted
   if you use none).

Never edit the pristine pack in place and then forget what you changed.
Keep the pack as shipped, copy `commands/` and `skills/` into your harness
working copy, adapt the copy, and run the guardrail check against the copy.

## Setup order

1. **Copy the pack** into your harness: `commands/` to its command
   directory, `skills/` to its skill directory.
2. **Create your config:** `cp bloodpack.config.example bloodpack.config`,
   edit it, and source it in the shell that launches the harness
   (`set -a; . ./bloodpack.config; set +a`). Keep your real config out of
   version control if it names private infrastructure.
3. **Create the core directories** named in the config (workspace, target,
   dig, ready, temp, helpers, references, phase roots) or point the
   variables at directories you already have.
4. **Replace literal `<YOUR_*>` text** in your working copy, or delete the
   sentences that depend on infrastructure you do not have.
5. **Decide each optional helper** (table below): provision it, substitute
   the minimal equivalent, or leave it empty so the phase reports
   `NOT RUN`/`BLOCKED`. Empty is a valid, safe answer.
6. **Set up the vault route** for credentials (see "Credentials").
7. **Run the guardrail check** against your working copy, with your
   config sourced (`set -a; . ./bloodpack.config; set +a`) or passed
   explicitly: `scripts/guardrail-check.sh /path/to/working-copy
   --config /path/to/bloodpack.config`. `$YOUR_*` references provisioned
   that way pass, including empty assignments (empty = feature disabled);
   only unprovisioned variables and literal `<YOUR_*>` text fail. It must
   exit 0 before the first hunt. On the pristine pack without a config it
   will (correctly) fail the placeholder check; use
   `--allow-placeholders` only to lint the pack as shipped.
8. **Smoke-test dry:** run `/gatekeeper` against a program page and confirm
   the agent quotes scope from the official page, names what is out of
   bounds, and stops where the gate says stop — before any testing phase.

## Variable map

Every `YOUR_*` variable in the pack, grouped. All of them also appear in
`bloodpack.config.example` with safe defaults.

### Core paths — required

| Variable | Meaning |
|---|---|
| `YOUR_WORKSPACE_ROOT` | Isolated workspace root for the hunt; the parent directory. |
| `YOUR_TARGET_ROOT` | Per-target root inside the workspace root (equal to it only for a single-target isolated workspace); raw evidence, hunt, and reports live under it. Phase skills fail closed if it resolves outside the workspace root. |
| `YOUR_DIG_ROOT` | Tree where pursued findings are copied for deep work. |
| `YOUR_READY_ROOT` | Tree for findings that passed every gate. |
| `YOUR_TEMP_ROOT` | Scratch space for the run. |
| `YOUR_HELPERS_ROOT` | Operator helper docs/scripts (coverage angles, ledgers). |
| `YOUR_REFERENCE_ROOT` | Local reference material the skills may read. |
| `YOUR_PHASE_HUNT_ROOT` | Phase hunt output root (default under target root). |
| `YOUR_PHASE_RAW_ROOT` | Phase raw-evidence root. |
| `YOUR_PHASE_REPORT_ROOT` | Phase report root. |
| `YOUR_ACCOUNTS_FILE` | Non-secret account inventory: labels + vault entry names only. |
| `YOUR_RESOURCE_GUIDE` | Operator guide to provisioned resources and caps. |
| `YOUR_PROJECT_RULES` | Operator project rules the skills must obey. |
| `YOUR_PROCESS_REGISTRY` | Append-only registry of background processes started. |

### Optional helpers and tools — empty means disabled

| Variable | Operator supplies | Minimal substitute / if absent |
|---|---|---|
| `YOUR_HUNT_BIN` | Directory of hunt helper binaries (phase events, leases). | No helpers: phases run manually, events recorded in artifacts. |
| `YOUR_HTTPX` | Path to an httpx binary, only for automated probing explicitly permitted by official scope/rules. | Skip automated probing; read official pages only. |
| `YOUR_MITMDUMP` | mitmdump binary for capturing your own test traffic. | No capture; rely on browser devtools/evidence you save. |
| `YOUR_ESCALATION_RESOURCE` | Escalation helper script. | Escalate by hand using the verdict skill. |
| `YOUR_BROWSER_PROFILE_COMMAND` | Browser profile manager command. | One manually managed profile, or no browser phase. |
| `YOUR_EMAIL_API_KEY_COMMAND` | Command printing an email API key **from the vault** at runtime. | No automated inbox polling; operator reads mail. |
| `YOUR_OOB_TOOL` | Out-of-band interaction tool. | No OOB tests; mark them `NOT RUN`. |
| `YOUR_CAPTCHA_SOLVER` | Only a captcha route explicitly permitted by official program rules; otherwise leave empty. | Operator solves manually where permitted, or registration is `BLOCKED`. |
| `YOUR_SMS_PROVIDER` | SMS verification provider name. | No SMS route; accounts needing it are `BLOCKED`. |
| `YOUR_PROXY_PROVIDER` | Proxy provider for live test traffic explicitly permitted by official scope/rules. | No live traffic unless explicitly permitted; otherwise local/passive only. |
| `YOUR_ALTERNATE_PROXY_PROVIDER` | Second proxy provider/geo for comparison passes. | Single-condition passes; say so in evidence. |
| `YOUR_FORWARDED_INBOX` | Forwarded inbox route for verification mail. | Operator-owned mailbox checked by hand. |
| `YOUR_NOTIFICATION_ENDPOINT` | Run-event notification endpoint (no secrets in URL). | No notifications; operator reads artifacts. |

### Browser and capture — optional, localhost by default

| Variable | Meaning |
|---|---|
| `YOUR_BROWSER_USER` | Dedicated low-privilege OS user for browser profiles; empty = current user. |
| `YOUR_BROWSER_HOME` | Browser profile home. |
| `YOUR_BROWSER_FLOW_DIR` | Captured browser flow summaries. |
| `YOUR_BROWSER_LEASE_DIR` | Browser profile lease files, if you run a lease system. |
| `YOUR_CDP_HOST` / `YOUR_CDP_BASE_PORT` | Chrome DevTools Protocol host/base port. Keep on `127.0.0.1`. |
| `YOUR_MITM_HOST` / `YOUR_MITM_BASE_PORT` | Capture proxy host/base port. Keep on `127.0.0.1`. |
| `YOUR_STEALTH_MODE` | Browser stealth toggle; keep `off`. Stealth/evasion is not a testing method unless official rules explicitly permit it. |
| `YOUR_STEALTH_FEATURES` | Stealth features; keep `off` unless official rules explicitly permit that exact method. |
| `YOUR_RESEARCH_HOST` | Host the research browser is confined to, per scope. |
| `YOUR_PRE_GATE_BROWSER_OWNER` | Lease owner label for pre-gate browser work. |

### Model and identity labels — non-secret

| Variable | Meaning |
|---|---|
| `YOUR_PROVIDER` / `YOUR_MODEL` / `YOUR_EFFORT` | Labels recorded in run artifacts. |
| `YOUR_STAMP` | Reviewer stamp written into artifacts. |
| `YOUR_LEASE_OWNER_PREFIX` | Prefix for lease owner labels. |

### Pre-gate paths

| Variable | Meaning |
|---|---|
| `YOUR_PRE_GATE_OUTPUT_ROOT` | Pre-gate assessment output root. |
| `YOUR_PRE_GATE_RESULT_PATH` | Pre-gate result JSON path. |
| `YOUR_PRE_GATE_ASSESSMENT_PATH` | Pre-gate assessment document path. |
| `YOUR_PRE_GATE_REPORT_SHA256` | Runtime: hash of the pre-gate report, filled by your controller. |

### Runtime-injected — leave empty in config

Your controller/dispatcher sets these per run. If you have no controller,
the operator sets them per session or the phases that need them report
`BLOCKED`. Never hard-code them in a committed file.

| Variable | Meaning |
|---|---|
| `YOUR_RUN_ID` / `YOUR_CYCLE_RUN_ID` | Run and cycle identifiers. |
| `YOUR_LEASE_CYCLE` | Lease cycle label. |
| `YOUR_SOFT_DEADLINE_AT` / `YOUR_HARD_DEADLINE_AT` | ISO-8601 run deadlines. |
| `YOUR_P10_RESULT_PATH` | Final-phase result path from the dispatcher. |
| `YOUR_CALLBACK_TOKEN` | Callback token. **Never in a file.** Injected ephemerally from the vault at runtime only, or not at all. |

## Controller and helper mapping

Map these roles onto your own stack — or consciously do without, accepting
procedural enforcement only:

| Role in the skills | You supply | If absent |
|---|---|---|
| Orchestrator / dispatcher | Your harness session, scheduler, or a human operator. | Operator runs phases one at a time. |
| Phase events (`$YOUR_HUNT_BIN/hunt-phase-event`) | Any append-only event log. | Record phase start/finish in artifacts. |
| Browser fleet + leases | Local browser profiles + a lease convention. | Single profile; no parallel authenticated work. |
| Capture proxy | mitmproxy or equivalent on localhost. | No traffic capture; evidence from saved responses. |
| OOB listener | Your own collaborator/OOB tool. | OOB-dependent tests are `NOT RUN`. |
| Email/SMS verification | Operator-owned inbox/numbers. | Registration phases are `BLOCKED` or manual. |
| Notifications | Any webhook/chat the operator controls. | Operator polls artifacts. |
| Approval gates (submit/fee/disclosure) | A human decision, recorded. | **Never absent.** No controller feature may auto-approve these. |
| Scope/egress enforcement | Allowlist + network controls in your controller. | Procedural only — the honest limit stated above. |

## Credentials

- Passwords, tokens, cookies, API keys, TOTP seeds, `otpauth://` URIs, and
  recovery codes never go into files, archives, logs, screenshots,
  reports, runbooks, config, or chat — including "private" folders.
- Artifacts name only the operator vault entry, for example
  `vault: bloodpack/<target>/account-a`, never its value.
- `YOUR_ACCOUNTS_FILE` is an inventory of labels and vault entry names.
  It is not a credential store.
- `YOUR_EMAIL_API_KEY_COMMAND` and `YOUR_CALLBACK_TOKEN` exist so a value
  can be fetched from the vault ephemerally at runtime. Writing the value
  into config defeats the entire rule.
- Prefer disposable test accounts the operator or triage can recreate from
  documented signup steps. If no vault route exists, durable access is
  `BLOCKED` or session-only — not written down.

## Guardrail check

```bash
scripts/guardrail-check.sh [/path/to/working-copy] [--allow-placeholders]
                           [--config /path/to/bloodpack.config]
```

Checks, all offline: `ADAPTATION.md` present; every `$YOUR_*` reference
in the working copy's `commands/` and `skills/` provisioned via the
sourced environment or the config file (`--config`, or
`<working-copy>/bloodpack.config` when present; parsed as text, never
sourced by the script; empty assignment = disabled, still provisioned)
and no literal `<YOUR_*>` placeholders left; gate and
live-testing-condition text present in every command, skill, and
`bloodpack-core`; no finding quotas, no non-owned-object confirmation
instructions, no obvious secret values, and no credential-storage
instructions. Exit 0
means the static checks pass — nothing more. Run it after every adaptation
edit and before every hunt.
