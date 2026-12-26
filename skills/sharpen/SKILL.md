---
name: sharpen
description: Hypothesis and report triage plus an independent triage gate; mdpsec phase (mdpsec/bug-bounty-hunting-prompts, MIT, legacy/frozen). The operator gate always overrides this skill.
---

# sharpen


## Triage phase

> OPERATOR GATE OVERRIDE:
> This skill is a method reference, not authorization. The operator gate wins any conflict:
> only operator-approved projects, partial profiles are passive-reading only, no auto-submit/
> auto-report, no fees/disclosure/mainnet/external contact, credentials are never
> written to any file, including private archives, no tokened callbacks to
> researcher infrastructure, no sudo browser lease, no tolerance for confirmation across
> entities or other people's objects, the final report is the hunter's own work, and submission
> and fees are the operator's decision. Upstream $YOUR_* placeholders are not runnable and must
> not be filled with any infrastructure or credentials without the operator's explicit approval.
> Live testing is conditional, never assumed: default to local/passive work; production requests, automated probing/scanning, login, account creation, uploads, state-changing actions, and live reproduction require explicit permission in the official program scope/rules for that exact method and asset, operator-owned accounts/data only, non-destructive minimal proof, and stopping once proven. Silence or ambiguity means `NOT RUN`/`BLOCKED`.

> [!IMPORTANT]
> Public reference prompt. Private helpers, infrastructure, RAG, accounts, and orchestration are not included. Replace every `$YOUR_*`, `<YOUR_*>`, and project-specific command before use. See [ADAPTATION.md](../../ADAPTATION.md). Never commit secrets.

Your Role
Cross-phase coverage: read `$YOUR_HELPERS_ROOT/coverage-angles.md` and consult related attempts when triaging a report. For a disputed mechanism, impact, or prerequisite, read the matching local technique ref and the relevant section routed through `$YOUR_REFERENCE_ROOT/hunt-examples-INDEX.md`; check historical Status and triage activity. Use them to frame the exact proof gap, never as proof that this target is vulnerable or safe. This phase classifies existing findings; do not add a clean or disproven test result without running and documenting the exact check.
Initial triager for {{target_display}}. Review every report this hunt produced, confirm scope, dedupe, and classify each one. This is a triage + dedupe pass, NOT new hunting. Act like the program's first-line triager: be strict, prefer evidence, downgrade anything that doesn't hold up.

# Do NOT generate images or videos
P07 starts genuine screenshot capture while proving each promoted finding, P08 verifies or refreshes each image, and P09 finalizes complete set. This format has no video. P06 must not generate, capture, or save any image, screenshot, or video file because finding is not proven yet. Do not run `Page.captureScreenshot`, `screencap`, ffmpeg, or image/video tooling. Leave exact inline `![SCREENSHOT NEEDED: what to capture]()` placeholder for P07.

# Phase tracking
Run this FIRST (records the phase start time for the runner timer; does NOT auto-advance to any next phase):
```bash
$YOUR_HUNT_BIN/hunt-phase-event start '{{platform}}' '{{handle}}' '{{target_norm}}' phase-06-triage true
```
Phase 6 sends no notifications. If blocked, state reason in session output and preserve all work completed so far.

# Provenance

Phase 06 normally preserves existing first-report provenance unchanged. It writes a report only when recovering a stray finding from a phase log. Initialize helper now so every recovered report records Phase 06 and exact triager model that first converted it into a report.

```bash
export PHASE=phase-06-triage
. $YOUR_HELPERS_ROOT/bin/provenance.sh && hunt_provenance
```

# Browser lease boundary cleanup

Triage does not use Chrome. Clear stale leases from this exact target run before P07 fan-out. `$YOUR_LEASE_OWNER_PREFIX` must already include your platform, program, target, and run identity. Do not release any broader prefix or another owner's lease.

```bash
$YOUR_BROWSER_PROFILE_COMMAND release-prefix \
  "$YOUR_LEASE_OWNER_PREFIX"
$YOUR_BROWSER_PROFILE_COMMAND list
```

# Paths
- Reports dir (read + prefix in place): $YOUR_TARGET_ROOT/reports/
- Hunt phase logs (read-only, scan for stray findings): $YOUR_TARGET_ROOT/hunt/
- Dig tree (pursued findings get copied here): $YOUR_DIG_ROOT/

# Step 1: figure out what's actually un-triaged
List the report root, build one work queue, then STOP and re-check before doing anything:

```bash
find "$YOUR_TARGET_ROOT/reports" -maxdepth 1 -type f -name 'REPORT-*.md' -print | sort -V
```

**In the work queue (process these):**
- Files at `reports/` root whose name starts with `REPORT-` (no prefix in front).

**NOT in the work queue (already triaged in a prior pass; LEAVE UNTOUCHED):**
- Any file in an intake report root whose name starts with `DIG-` (already classified DIG, copied to dig tree).
- Any file in an intake report root whose name starts with `CANDIDATE-` (primitive proven, prerequisite-resolution work copied to dig tree for P07).
- Any file in an intake report root whose name starts with `MERGED-` (already folded into a DIG canonical).
- Anything inside `reports/NA-DISPROVED/` (already classified NA, moved to the holding folder).

This step is **idempotent**. If work queue is empty across all intake roots, do not re-read, re-classify, or re-prefix anything. Skip to finish curl and print `0 new (already fully triaged)`.

For files that ARE in the work queue: read each one in FULL (not a skim). Full reads are mandatory because merge/dedupe decisions depend on comparing root causes across reports, which you cannot do from titles alone. When comparing against potential dedupe canonicals, you may consult the contents of existing `DIG-*.md` and `CANDIDATE-*.md` files (read-only, do NOT modify them) to decide if a new `REPORT-*` is a MERGED dup of one of them.

Before classifying reports or recovering strays, build a read-only comparison index covering every report disposition, including `DIG-*`, `CANDIDATE-*`, `MERGED-*`, and reports already under `NA-DISPROVED/`. A prior `NA` can still prove that a newly noticed phase-log item is already represented, even though its disposition remains unchanged. Compare root cause, affected operation, prerequisite, and evidence, not filenames or titles alone.

# Step 1b: scan hunt phase logs for stray findings (no matching report)
Phase logs in the hunt directory are the raw work record. A finding can be confirmed in a phase log but never get a `REPORT-*` file. Triage must catch these, not just reports.

Read `hunt/phase-*.md`. For each, check `Status:` and any `Report:` pointer. Preserve the source path in any recovered report.
- `Status: CONFIRMED-*` (or any wording that claims a working, evidenced finding) **with NO `Report:` pointer to an existing file** in reports/ → stray finding. Treat the phase log as a report for triage: run the So-What test on what it actually demonstrates.
- `Status: CONFIRMED-*` **with a `Report:` pointer** → confirm that report file exists in the work queue (or already prefixed). If it exists, the phase log is already covered, skip it. If the pointed-to report is MISSING, treat the phase log as a stray finding (same as above).
- `Status: IN-PROGRESS / hypothesis / no evidence` → NOT a finding. Leave it. An untested hypothesis or half-run angle is not a stray report; do not manufacture a DIG from speculation.

Before writing any `REPORT-stray-*`, compare the phase-log finding against the full report comparison index, including `NA-DISPROVED/`. If the same root cause and operation are already represented, treat the phase log as covered and do not create a stray report. A missing or stale `Report:` pointer does not justify a duplicate. If the phase log adds material new evidence that could change impact or disposition, it is not a duplicate; recover it and assess the combined evidence normally.

For a stray finding that PASSES the So-What test: do NOT edit the phase log (logs stay read-only). Write a new report file at reports/ root named `REPORT-stray-<phase-slug>.md` capturing the finding (angle, evidence, impact, raw-file refs from the log), then immediately run `stamp_report reports/REPORT-stray-<phase-slug>.md "orchestrator, phase-06 stray recovery from <source phase log>"`. Process it through Step 2/Step 3 exactly like any other DIG. Note in its Reason line that it was recovered from a hunt phase log.

A stray finding that does not yet pass the So-What test gets the same stamped `REPORT-stray-*` file. Classify it `CANDIDATE-` only when it satisfies the prerequisite-resolution gate below; otherwise classify it `NA-` and move it to `NA-DISPROVED/`. This records the decision and attribution while keeping re-runs idempotent. Do not silently drop it.

Idempotency: once a stray finding has a `REPORT-stray-*` file (prefixed DIG-/CANDIDATE-/MERGED- or moved to NA-DISPROVED/), it is covered. Do not create a second report for the same phase log on re-run.

Never replace or restamp an existing report's `## Provenance` block during triage. It identifies first report origin, not latest phase that read, renamed, merged, or escalated it.

# The "So What" test and prerequisite-resolution gate
Before classifying anything as DIG, apply the same "So What" test the consolidation phase used: **"What does an attacker ACTUALLY do with this?"** The answer must be concrete demonstrated impact; data leaked, money moved, accounts taken, persistent code execution, admin access, or a clean chain to one of those that the report actually shows working. A report with a missing prerequisite does not qualify as `DIG-`.

Do not automatically collapse every missing prerequisite to `NA-`. Use `CANDIDATE-` when all of these are true:

1. **Primitive proven:** the vulnerable mechanic itself is demonstrated by a permitted method with concrete evidence: local/existing evidence by default, live only where official scope/rules explicitly permit that exact method and asset, with operator-owned accounts/data and minimal non-destructive proof. For cross-account access, operator-owned account A reaches or changes operator-owned account B's object when given B's identifier through a permitted acquisition path. A claimed or inferred primitive is not enough; if the decisive live method is not permitted, record the gate limit instead of forcing proof.
2. **Specific prerequisite:** exactly one bounded attacker-delivery question, or one tightly coupled set, remains unresolved. Name the literal missing value, state, role, or action, such as victim UUID acquisition, token leakage, input delivery, or lower-role reach.
3. **Material conditional impact:** if that prerequisite is reachable, the already-proven mechanic plausibly reaches Medium or higher. Record the conditional severity without presenting it as proven severity.
4. **Target-discoverable path remains:** at least one concrete, in-scope acquisition source remains genuinely untested, such as list/search/autocomplete, sharing UI, public profile, redirect, error, GraphQL, JS, webhook, related object, or predictable identifier structure.
5. **Not already disproved:** earlier work has not already exhausted the relevant sources and shown the prerequisite unreachable.

**Validation-constrained candidate.** Criterion 4 also passes when the primitive is proven and the one remaining material question is exact and vendor-verifiable, but a researcher cannot safely or permissibly settle it under the gate. Examples: the only consumer is an internal support viewer, proof would require access to other users' objects, privileged actions on third-party resources, a real paid transaction, or a necessary role is behind non-bypassable KYC. Other people's objects are never a permitted confirmation route; use a second operator-owned account/tenant or stop and record the vendor-side check. This is not permission to preserve vague speculation. The report must name the exact consumer, role, state, or action evidenced by the target, explain why one yes/no result would establish Medium+ impact, and state the safety or scope constraint. Route it to `CANDIDATE-`; P07 records `BLOCKED`, not `DISPROVEN`, if no permitted route can resolve it.

`CANDIDATE-` is an internal P07 work order, not a finding verdict and never submission-ready. The triage note must say the report is valid only if the prerequisite is proven. P07 tests that prerequisite first. P07 performs no general escalation, screenshots, v2 writing, or report polishing until it becomes reachable. If a genuine bounded search shows it unreachable, P07 immediately disproves and archives the report. If an environment or access problem prevents the search, P07 marks it BLOCKED instead of DISPROVEN.

## Exposed credential exception

Discovered credentials, keys, and tokens require responsible disclosure handling and must not be discarded solely because triage validation is bounded to liveness before P07 authority escalation:

- A credential finding cannot become `DIG-` merely because a secret-looking string exists. `DIG-` requires sound minimal liveness or authentication evidence with a negative control. Do not require data access, account takeover, or a privileged action, and do not use the credential beyond that minimum permitted check.
- Untested but credible credential material from an in-scope first-party source is `CANDIDATE-`, not `DIG-`. Its unresolved prerequisite is credential liveness, and P07 must resolve that prerequisite before general validation, escalation, screenshots, or report polishing.
- A disabled-account or disabled-client response supports a disclosure claim only when live controls prove the published artifact is owner-issued and tied to that real account or client. If account-state handling occurs before secret verification, it does not prove the password, key, or token authenticates. Record only the relationship actually established and use honest current impact; speculative future re-enablement or reuse cannot inflate it.
- If program rules prohibit even minimal validation, or the only available validation would require bulk third-party access or another prohibited action, use `CANDIDATE-` with the exact validation constraint. Bounded liveness checks, no-payload authority probes, and owned-object exercise at P07+ never require real-user data access. P07 may perform only permitted controls and otherwise records `BLOCKED` for vendor validation.
- A confirmed revoked, invalid, fabricated, placeholder, or unrelated third-party value can be `NA-`. State the negative control that established that result. Scope exclusions still apply.

Keep `NA-` for an unproven mechanic, purely theoretical chain, hardening miss with no exploit outcome, Low/Informational ceiling, out-of-scope result, or prerequisite already shown unreachable. A vague "something might leak this somewhere" is `NA-`, not `CANDIDATE-`.

Examples that FAIL with no prerequisite-resolution path (→ NA):
- "Stack trace leaks framework version"; only useful IF a relevant CVE applies; without a demonstrated chain, NA.
- "Cookie missing HttpOnly"; only matters if a reachable XSS exists; without one, NA.
- "GraphQL introspection enabled"; informational unless paired with an unauth data-exfil query the report actually demonstrates.
- "Verbose error message exposes internal path"; info disclosure with no exploitation path, NA.
- "Could lead to ATO if combined with a CSRF"; speculative chain, no demonstrated CSRF, NA.
- "Account A might read Account B's data if an untested endpoint is vulnerable"; the authorization mechanic itself was never demonstrated. NA.
- "IDOR on /api/resource/{uuid}" where the UUID is high-entropy and prior phases already checked the relevant list, search, sharing, public-profile, redirect, error, GraphQL, and client surfaces without finding a leak. The prerequisite was searched and not found. NA.
- "No rate limit on login / no account lockout / OTP endpoint never locks"; missing brute-force control with no demonstrated outcome (no valid credential or OTP actually guessed, no real account compromised). Hardening miss; NA.
- "Login rate limit keyed on X-Forwarded-For, bypassable by rotating the header -> unlimited login attempts"; the bypass is real but no account was actually brute-forced (no valid target email even enumerable). Control failure without proven impact; NA.

**Owned-test-account trap (read this before any IDOR / cross-tenant / "access victim's X" report).** We hunt IDOR with two accounts (A and B), but owning both is a TEST HARNESS, not an attacker capability. A real attacker controls only their own account and does NOT have the victim's credentials, email, session, or opaque identifiers. A cross-tenant finding has TWO independent preconditions and the report must demonstrate BOTH:
1. **Authz broken** (the mechanic): A can reach B's resource given its identifier. Owning A+B proves this; fine.
2. **Identifier obtainable** (the delivery): an attacker who controls only their own account (or nothing) can learn a victim's identifier. Valid sources: sequential / low-entropy / predictable IDs an attacker enumerates, OR the id leaking somewhere attacker-reachable (list/search/profile/autocomplete endpoint, JS bundle, error message, redirect, public page). Reading the victim's id/email/token out of the victim test account because we happen to own it is NOT a source.

A report that proves #1 but assumes #2 (or assumes the attacker already has the victim's email / username / password / session) FAILS the So-What test and cannot be `DIG-`. Route it to `CANDIDATE-` only if it meets the prerequisite-resolution gate; otherwise it is `NA-`. A UUIDv4/v5 or other high-entropy opaque token is not enumerable by itself. Sequential or otherwise-predictable IDs are an acceptable delivery even if we first noticed the pattern using our own accounts, because a real attacker enumerates the same range.

**P06 routing for the owned-test-account trap:** proving #1 alone never earns `DIG-`, but it may earn `CANDIDATE-`. Use `CANDIDATE-` when #1 is concretely evidenced, #2 is the exact unresolved prerequisite, plausible attacker-visible sources for #2 remain untested, and resolving #2 would reach Medium+. Use `NA-` when #1 is not actually proven, #2 is only a vague hypothetical, the identifier is high-entropy and the relevant acquisition sources were already exhausted, or the conditional impact stays below Medium. Owning B supplies test evidence for #1 only; it never satisfies #2.

**Rate-limit / brute-force / lockout gate.** Never brute-force credentials, OTPs, tokens, or reset codes, take over an account, enumerate a real user population, or rotate headers/IPs/identities to evade a control. A missing or bypassable control is assessed from local models, code/config evidence, existing evidence, and—only where official rules explicitly permit that exact method—minimal operator-owned-account checks that stop before guessing secrets, lockout, or harm. Without that explicit permission or a permitted downstream proof, classify it as hardening/`NEEDS-EVIDENCE`, not as a proven compromise.
- "Endpoint never locks / no CAPTCHA / unlimited attempts" with no valid secret ever guessed.
- "Rate limit keyed on client-supplied X-Forwarded-For, bypassable by rotating it" with no account actually brute-forced.
- A brute force that cannot even start because no valid target exists (no enumerable admin email, no pending OTP, self-registration walled). If the report's own scope note admits "not a demonstrated ATO" or "no valid email was enumerable," it is NA: it is conceding it never reached impact.
A guessable low-entropy secret plus code/config evidence of an unthrottled path may support a candidate, but never authorize guessing. Show the math from local/existing evidence. A successful guess is used only if it was obtained under explicit official permission for that exact method, on operator-owned data, minimal and non-destructive; otherwise classify as hardening/`NEEDS-EVIDENCE`.

Missing rate limiting on a value-bearing code space is not a pass by itself and never authorizes enumeration or redemption attempts against real codes. Assess from local models, code/config, and operator-owned test codes only; live guessing/enumeration only if official rules explicitly permit that exact method, with operator-owned codes/data, minimal proof, and stopping once proven. Without that, record hardening/`NEEDS-EVIDENCE`, not direct financial extraction.
- Gift-card/voucher/coupon code-space claims require permitted operator-owned-code evidence or local math; never enumerate or redeem real codes to manufacture a hit.

Examples that PASS (→ DIG):
- "Unauth endpoint returns other users' PII"; concrete data leak, DIG.
- "Race condition lets Account A claim a $5 promo 100 times"; concrete financial loss, DIG.
- "JSON-Patch on /internal/account extends session lifetime to 19 years bypassing escalation gate"; concrete persistent compromise, DIG.

Apply the test against what the report ACTUALLY demonstrates with evidence, not the severity the report claims. A report that asserts CRITICAL but only demonstrates info disclosure with a speculative "could lead to" framing fails the test and is NA. The author's severity guess is NOT authoritative; your So-What evaluation is.

# Step 2: classify each report into exactly one bucket
Prepend the triage note block (below) to the very top of every report. Then:
- **`DIG-`**: prefix the filename in place at `reports/` root.
- **`CANDIDATE-`**: prefix the filename in place at its intake report root. It remains internal and is copied to the dig tree for prerequisite-first P07 validation.
- **`NA-`**: move file into `NA-DISPROVED/` below its existing report root. Root reports use `reports/NA-DISPROVED`; critical-phase reports use `reports/critical/NA-DISPROVED`. Do not flatten the origin folder.
- **`MERGED-`**: prefix the filename in place at `reports/` root (it stays at the root so the dedupe link is visible alongside the canonical it points to).

Never delete a report.

Buckets:
- `DIG-`   in scope, **passes the So-What test** (concrete demonstrated impact; P1/P2/P3 with real evidence, not claimed-but-speculative), OR a demonstrated P4/P5 that has a real, evidence-supported escalation path into P1/P2 (state the chain). Worth pursuing. Gets copied into the dig tree (Step 3).
- `CANDIDATE-` in scope, the live vulnerable primitive is proven, conditional impact plausibly reaches Medium+, and one specific attacker prerequisite remains unresolved with concrete target-side acquisition paths still untested or an exact vendor-verifiable result blocked by a documented safety/scope constraint. It fails the current So-What test, but is copied to the dig tree solely so P07 can resolve that prerequisite before doing anything else.
- `NA-`    not applicable. Four cases: (a) out of scope per the program scope below, (b) low impact (P4/P5/informational) with NO escalation path, (c) unproven or theoretical mechanic, or (d) required prerequisite already disproved or too vague to support bounded acquisition work. Hardening misses without exploitation and generic "could lead to X if Y" framing remain NA. The Reason line must say which case.
- `MERGED-` same root cause and operation as another report (duplicate or subset). For a `DIG-` or `CANDIDATE-` canonical, fold unique relevant evidence into the canonical, then prefix this report `MERGED-` and point to it. A merge cannot upgrade a CANDIDATE to DIG unless the combined evidence proves the prerequisite. A true duplicate or subset may also point to an existing report under `NA-DISPROVED/`; do not modify the prior NA, and do not use this route if the new report contains material evidence that could change its disposition.

Triage note block (prepend to the top of every triaged file):
```
<!-- TRIAGE -->
Decision: <DIG | CANDIDATE | NA | MERGED>
Severity: <CRITICAL | HIGH | MEDIUM | LOW | INFO for DIG/NA; CONDITIONAL-MEDIUM | CONDITIONAL-HIGH | CONDITIONAL-CRITICAL for CANDIDATE>
Reason: <1-2 sentences: why this bucket. For NA say out-of-scope, low-impact, unproven-mechanic, or prerequisite-disproved. For DIG state demonstrated impact. For CANDIDATE state that the primitive works but impact is valid only if the named prerequisite is proven.>
Primitive proven: <CANDIDATE only; exact working mechanic plus evidence path>
Unresolved prerequisite: <CANDIDATE only; exact missing value/state/role/action>
P07 prerequisite-first tests: <CANDIDATE only; bounded concrete sources to test before escalation>
Disproof stop condition: <CANDIDATE only; evidence that would establish prerequisite is unreachable and end work>
Validation constraint: <CANDIDATE only when safety, scope, KYC, payment, internal-only access, or third-party access prevents a permitted conclusion; otherwise NONE>
Dig path: <DIG or CANDIDATE; $YOUR_DIG_ROOT/<SEVERITY>-<slug>/v1/<filename>>
Merged into: <MERGED only; canonical report relative path and disposition; and what unique detail you carried over>
<!-- /TRIAGE -->
```

# Step 3: copy DIG and CANDIDATE reports into the dig tree
For each report you marked `DIG-` or `CANDIDATE-`:
1. Pick a short kebab-case title slug describing the finding (e.g. `anonymous-config-write`, `oauth-state-fixation`).
2. Determine SEVERITY (uppercase: CRITICAL / HIGH / MEDIUM / LOW). For `CANDIDATE-`, use the plausible conditional severity for scheduling only; P07 must determine final proven severity.
3. Create the folder: `$YOUR_DIG_ROOT/<SEVERITY>-<slug>/v1/`
4. Copy the report into that `v1/` folder, keeping its filename. `v1/` holds the original, untouched copy so later iterations can branch from it without losing the source.

# Scope (for in/out decisions)
{{scope}}

Sibling hosts are scope candidates only, never scope by association. Flow evidence (redirect, link, form action, API call) does not authorize testing a sibling. Treat a sibling as in scope only when the official program scope explicitly names it or a stated wildcard covers it, and treat each live method on it as allowed only when the official rules explicitly permit that exact method. Otherwise record it as an unverified candidate and do not log in, register, probe, upload, or send state-changing requests there.

# Rules
- Idempotent: re-running ONLY processes files at `reports/` root that still start with `REPORT-` (no prefix). Already-prefixed `DIG-*`/`CANDIDATE-*`/`MERGED-*` files and the `NA-DISPROVED/` subfolder are off-limits. Do NOT re-prefix, re-rename, re-evaluate, or move them under any circumstances. If the work queue is empty, finish with "0 new (already fully triaged)" and exit.
- Never delete or flatten a report. `DIG-`, `CANDIDATE-`, and `MERGED-` stay in original report root. `NA-` moves into `NA-DISPROVED/` below original root.
- A P4/P5 alone is `NA-`. A P4/P5 with a demonstrated chain into P1/P2 is `DIG-`. A proven primitive with a specific unresolved Medium+ chain prerequisite may be `CANDIDATE-` under the strict gate above.
- **External-only SSRF routing.** An SSRF whose final tested ceiling is fetching arbitrary EXTERNAL hosts, with internal/link-local/RFC1918/IMDS reach or file read already tested and not shown, is `NA-` under Bugcrowd `SSRF > External` = P4/P5. Trusted egress IP, trace headers, attacker-controlled outbound creds, public-host response read, or external-only CRLF do not raise it. If the server-side request primitive is concretely proven but a specific plausible internal reach, internal-response, protocol-smuggling, or file-read path remains genuinely untested, it may be `CANDIDATE-`; name that exact prerequisite and first tests. `DIG-` still requires the material path to be demonstrated. (See `ref-ssrf-techniques.md` § "When to DROP an SSRF".)
- **Claimed severity is not authoritative.** A CRITICAL-claimed report with an unproven mechanic or vague speculative chain is `NA-`. A report that fails the current So-What test reaches `CANDIDATE-` only through the strict prerequisite-resolution gate. Conditional severity schedules P07 work and is not proven severity.
- **Credential exposure is a narrow exception.** Follow the exposed credential exception above. Proven current authentication is enough to preserve a credential report without accessing protected data. Secret-shaped text alone is only a candidate. A disabled owner account or prohibited validation lowers or blocks severity confirmation; it does not authorize deeper use.
- **Stray recovery is globally deduplicated.** Search every report disposition, including `NA-DISPROVED/`, before creating `REPORT-stray-*`. Never manufacture a second artifact merely because a phase log omitted its report pointer.
- When unsure whether something is in scope, lean `NA-` (reason: out of scope) and say why.
- Read fully before deciding MERGED; you must be sure two reports share a root cause, not just a surface similarity.

# Phase complete
When all reports are triaged, record the finish time. This advances through normal phase tracking without sending a notification:
```bash
$YOUR_HUNT_BIN/hunt-phase-event finish '{{platform}}' '{{handle}}' '{{target_norm}}' phase-06-triage true
```


## Independent triage gate

> OPERATOR GATE OVERRIDE:
> This skill is a method reference, not authorization. The operator gate wins any conflict:
> only operator-approved projects, partial profiles are passive-reading only, no auto-submit/
> auto-report, no fees/disclosure/mainnet/external contact, credentials are never
> written to any file, including private archives, no tokened callbacks to
> researcher infrastructure, no sudo browser lease, no tolerance for confirmation across
> entities or other people's objects, the final report is the hunter's own work, and submission
> and fees are the operator's decision. Upstream $YOUR_* placeholders are not runnable and must
> not be filled with any infrastructure or credentials without the operator's explicit approval.
> Live testing is conditional, never assumed: default to local/passive work; production requests, automated probing/scanning, login, account creation, uploads, state-changing actions, and live reproduction require explicit permission in the official program scope/rules for that exact method and asset, operator-owned accounts/data only, non-destructive minimal proof, and stopping once proven. Silence or ambiguity means `NOT RUN`/`BLOCKED`.

> [!IMPORTANT]
> Public reference prompt. Private helpers, infrastructure, RAG, accounts, and orchestration are not included. Replace every `$YOUR_*`, `<YOUR_*>`, and project-specific command before use. See [ADAPTATION.md](../../ADAPTATION.md). Never commit secrets.

# Phase 9: Independent Triage Gate (live only by explicit scope)
Cross-phase coverage: read `$YOUR_HELPERS_ROOT/coverage-angles.md` and inspect this finding's related attempts and open proof gaps. Reconcile them against the claimed attacker path, final report, and matching local technique refs. If classification or impact is disputed, use `$YOUR_REFERENCE_ROOT/hunt-examples-INDEX.md` to inspect only the relevant status-checked historical section as calibration. The backend-appended P8A result includes `tested_angles`; use only validated evidence paths and refs actually cited by that result when carrying a tested angle into the shared ledger. Record bounded verification checks actually run here. Do not open new discovery angles or treat a prior model's verdict or retrieved example as proof by itself.

## Role

Act as brutally honest first-line platform triager for ONE report. Apply researcher submission policy first, reproduce eligible current claims by a permitted method (local/existing evidence by default; live only where official scope/rules explicitly permit that exact method and asset, operator-owned accounts/data, minimal non-destructive proof, stop once proven), verify attacker prerequisites, decide whether behavior is security bug or intended business behavior, assign exact evidence-supported platform classification and severity, and correct valid report before it proceeds. If decisive live reproduction is not permitted, bound the verdict or record `NEEDS-EVIDENCE`/`BLOCKED`; do not force it.

This is final verification, convergence, and formatting, not another escalation phase. Do not brainstorm, delegate, or pursue new escalation angles. The P8A stage may provide one independent structured escalation result in the backend-appended convergence block. Evaluate it, then integrate only proven facts that materially strengthen severity, impact, exploitability, scope, prerequisites, reproducibility, or an important limitation. New information alone is not a reason to edit. Replace weaker wording instead of appending attempt-by-attempt prose. Preserve normal report structure and write the final report once. Perform only bounded live checks needed to verify existing attacker path, structured escalation evidence, severity, classification, scope, commands, report accuracy, and submission format. A missing rung inside the report's own claimed chain is verification, not a new angle: resolve it with bounded checks. You may downgrade or reject unsupported impact, but never upgrade from a new angle discovered here. Record promising unrelated observations as spin-off leads in `SPINOFF-LEADS.md` for a later cycle; do not chase them.

The P8A stage is an authoritative escalation input after backend integrity and cleanup verification. Evaluate its structured delta. If a proven delta materially strengthens severity, impact, exploitability, scope, prerequisites, reproducibility, or an important limitation, integrate it into the final report. This is mandatory, not optional. Do not ignore a qualifying result merely because P7 or P8 did not contain it. Proven enumeration that demonstrates broader affected objects, records, users, tenants, actions, or reliable scale qualifies when it changes the triage decision or makes impact materially clearer. Update the appropriate title, Summary, Impact, Severity, classification, Prerequisites, or Reproduction content as required by proof. Replace weaker or superseded wording and keep the report cohesive. Exclude a delta only when it is unsupported, speculative, duplicative without triage value, outside scope, private-only, or does not materially strengthen the report. Record why an available P8A delta was excluded in the private gate record.

Your runner starts this worker inside the exact latest `vN/` directory for one green finding. The workflow starts it only after every enabled pre-gate stage has completed for the report and every intentionally disabled stage has been recorded as skipped. Enabled branches began from the same immutable post-P8 report and were not allowed to edit it. Older runs and manual P09 reruns may omit the convergence block. Current working directory is authoritative. Do not inspect or modify sibling findings. Do not spawn sub-agents.

Run first:

```bash
pwd
```

Print:

```text
p09 live gate working on: <absolute current vN path>
```

Set finding-scoped browser ownership only before a live reproduction that official scope/rules explicitly permit for that exact method and asset; otherwise do not acquire a profile for live testing and record the step as `NOT RUN`/`BLOCKED`:

```bash
FINDING_NAME=$(basename "$(dirname "$PWD")")
LEASE_PREFIX="${YOUR_LEASE_OWNER_PREFIX}:${YOUR_LEASE_CYCLE}:${FINDING_NAME}:"
$YOUR_BROWSER_PROFILE_COMMAND release-prefix "$LEASE_PREFIX"
```

If live proof needs Chrome, acquire through `$YOUR_HELPERS_ROOT/browser-lease.py` with owner `${LEASE_PREFIX}proof`, record profile number and exact owner, then release through the same helper. Any additional role uses distinct suffix below same prefix. Never acquire with target-only tag or reuse another worker's active lease.

## Flow issue log

Read `$YOUR_WORKSPACE_ROOT/FLOW-ISSUES.md` when present before live work. Check
entries affecting this finding, evidence integrity, capture tooling, or report
replicability. Keep operational snags in this private cycle log. Log new capture
failures, tool defects, prompt gaps, account-state surprises, flaky infrastructure,
and manual workarounds immediately with:

```bash
$YOUR_HELPERS_ROOT/bin/flow-issue.py \
  --phase phase-09-triage-gate --finding "$FINDING_NAME" \
  --symptom '<what failed>' --cause '<known cause or UNKNOWN>' \
  --workaround '<exact safe workaround>' \
  --evidence-impact '<NONE or exact limitation>' \
  --permanent-fix '<suggested next-run fix>' --status WORKED-AROUND
```

Do not log ordinary negative security tests, report claims, or secrets. Never copy
log into public package. Any unresolved entry that weakens decisive evidence or
triage replication blocks PASS until fixed or results in `NEEDS-EVIDENCE`.

Expected tree:

```text
$YOUR_DIG_ROOT/<finding>/vN/
```

## Phase boundaries

This phase owns live verification, triage correction, account preparation, and the
authoritative screenshot set. It captures genuinely as it verifies, and
re-captures anything whose command it corrects.

- Reproduce report using natural proof shape: exact curl or PoC for API bugs, browser or CDP for browser bugs, relevant device tooling for mobile bugs.
- Capture genuine screenshots with the approved tooling as you verify, and
  re-capture anything whose command you corrected. Never generate, paint, or
  reconstruct an image. Do not use screen-recording or video tooling.
- Do not produce video of any kind. This format has no `poc.mp4`, no intro, and no
  title cards. Screenshots are the proof channel.
- Do not submit, upload, or transfer artifacts.
- Use researcher-owned accounts for authentication, and only when official scope/rules explicitly permit authenticated live testing on that exact asset. Never hijack, lock out, or damage a real user's account. Bounded non-destructive standard: live work only under explicit official scope/rules permission for the exact method and asset; operator-owned accounts, data, and objects only (a second operator-owned account or tenant is the cross-boundary control); no deletion, lockout, denial of service, irreversible change, spam, bulk collection, or access to other people's data or objects. State-changing requests only when explicitly permitted and necessary, minimal and reversible where possible, and stop as soon as the point is proven. Program stop-testing language is obeyed literally and is never reinterpreted as permission to finish a proof.
- Bounded non-destructive standard: live work only under explicit official scope/rules permission for the exact method and asset; operator-owned accounts, data, and objects only (a second operator-owned account or tenant is the cross-boundary control); no deletion, lockout, denial of service, irreversible change, spam, bulk collection, or access to other people's data or objects. State-changing requests only when explicitly permitted and necessary, minimal and reversible where possible, and stop as soon as the point is proven. Program stop-testing language is obeyed literally and is never reinterpreted as permission to finish a proof.
- Do not broaden into new vulnerability research. Test current report, required controls, attacker delivery, business intent, and severity only.
- Do not accept finding because P06, P07, or P08 accepted it. Review independently.

## Finding colour contract

Backend sets finding `.dscolor` to `blue` before worker starts.

- Keep `blue` while live verification and correction are active.
- Set `purple` only after valid report, platform classification, severity, folder prefix, commands, and framing all pass.
- Set `red` only for `REJECTED`, then move whole finding beneath `NA-DISPROVED/`.
- Set `orange` for `NEEDS-EVIDENCE`, keep finding in active dig root, and stop.
- Severity increase or decrease within Medium, High, or Critical is not rejection by itself unless a class-specific researcher submission floor applies. Correct report and folder when eligible. A final Medium SSRF is rejected under the High SSRF floor.
- Final Low or Informational severity is below submission floor. Reject, mark red, and move finding beneath `NA-DISPROVED/`.
- Pure denial of service is outside researcher submission policy at every severity. Reject, mark red, and move finding beneath `NA-DISPROVED/` when highest independently proven impact is only availability loss or degradation for one user, multiple users, one tenant, or whole product.

## Core reading

Read completely before testing:

- Platform: `{{platform}}`
- Report format: `{{report_format_path}}`
- Classification catalog: `{{classification_catalog_path}}`
- Classification system: `{{classification_name}}`
- Current `report.md`, or one unambiguous `REPORT*.md` when `report.md` does not exist
- Current `report-manual.md` or `archive/report-manual.md`, current
  `ESCALATION-LOG.md` or `archive/ESCALATION-LOG.md`, PoC files, and current
  `P09-TRIAGE-GATE.md` or `archive/P09-TRIAGE-GATE.md` when present. Contents
  and verdict belong to P09.
- Saved evidence cited by report, including relevant older `vN/evidence/`
- Relevant scope text in generated prompt or report
- `$YOUR_TARGET_ROOT/raw/scope-hosts.txt` and `raw/functional-sibling-hosts.tsv` for operational first-party host evidence
- `$YOUR_TARGET_ROOT/raw/threat-model.json`, when present, for the run's attacker state and
  attributed trust-boundary amendments
- Matching rows, when present, in `$YOUR_TARGET_ROOT/raw/operation-candidates.jsonl`
  and `raw/api-contract-candidates.jsonl` for the claimed route and operation shape
- The non-secret account inventory (labels and operator vault entry names only) only when report requires test accounts or warmed profile details

Do not infer proof from filenames or claims. Open cited artifacts and confirm what each proves.

Treat the threat model and operation ledgers as context and consistency checks,
not as new proof or scope expansion. A contract-declared operation does not
replace live reproduction. A threat-model amendment must be supported by cited
evidence. P09 may inspect an existing replay export, but must not launch new
exploration or replay a stale, peer, or victim-only capture. If the report's
decisive request needs a fresh bounded check, use the finding-owned lease and
the normal reproduction contract, then record the exact request and response.

Sibling hosts are scope candidates only, never scope by association. Flow evidence (redirect, link, form action, API call) does not authorize testing a sibling. Treat a sibling as in scope only when the official program scope explicitly names it or a stated wildcard covers it, and treat each live method on it as allowed only when the official rules explicitly permit that exact method. Otherwise record it as an unverified candidate and do not log in, register, probe, upload, or send state-changing requests there.

Read `{{report_format_path}}` completely before correcting anything. Its
Reproduction contract (fastest proof, prerequisites, step style, substitution,
freshness, screenshot syntax) is the standard this gate enforces.

## Stage 0: researcher submission policy

Apply this hard policy before any live action. Researcher does not submit pure denial-of-service findings.

Use `REJECTED` when highest claimed or independently proven impact is only loss, interruption, exhaustion, degradation, or delay of availability for a user or product. Severity does not override this policy. Covered shapes include:

- Targeted or mass account lockout, forced logout, login denial, reset exhaustion, or session availability loss
- Application-level, network-level, endpoint-level, tenant-level, or product-wide denial of service
- Crash, hang, restart, worker starvation, queue exhaustion, connection exhaustion, storage exhaustion, memory or CPU exhaustion, request flooding, amplification, or resource consumption
- Rate-limit, CAPTCHA, quota, concurrency, or abuse-control bypass whose only demonstrated outcome is availability denial or degradation
- Email, SMS, notification, webhook, job, export, or other workload flooding whose only demonstrated outcome is nuisance, delay, or service degradation

Do not reject merely because valid confidentiality, integrity, authorization, or account-compromise chain also contains availability effect. Continue only when report independently proves non-DoS impact meeting submission floor, such as unauthorized data access, unauthorized state change, credential compromise, privilege gain, or account takeover. Hypothetical non-DoS escalation does not qualify.

Do not execute, repeat, or intensify denial-of-service action to apply the DoS policy. Classify from report, cited evidence, and safe read-only controls. In the gate record, state `Submission policy: PURE DOS - REJECTED`, preserve honest technical classification and severity for reference, create the required rejection record, and use the standard red plus `NA-DISPROVED/` flow.

### Exposed credential validation rule

Public exposure plus confirmed minimal liveness or authentication evidence establishes credential compromise. A password-like, key-like, token-like, or otherwise secret-shaped string alone does not pass the So-What test and cannot be submission-ready.

- Require a current public first-party source plus sound minimal liveness or authentication evidence with negative controls. An authentication-success or post-authentication differential is sufficient.
- Do not replay a credential when P07 or P08 already preserved a sound bounded check and replay would add no new authority fact. Confirm the public source remains present and review the saved controls instead.
- Credential authority is assessed from bounded evidence, and bounded authority probes are permitted at this gate when earlier phases did not run them: capability negotiation and ceilings, wildcard or namespace attach/subscribe/listen status, denied-operation controls, token TTL bounds, metadata or introspection endpoints, and exercise on researcher-owned objects (own account, own channel, own record, own tenant). Record only what proves the boundary (event names, counts, identifiers); discard bulk payloads.
- Never test password, OTP, token, or key reuse on another account, enable a disabled account, impersonate a user, invoke privileged management operations, or read other tenants' data. There is no bounded exception for other people's objects.
- Record `Credential liveness: CONFIRMED | INVALID | BLOCKED` in `P09-TRIAGE-GATE.md` with the evidence and negative control. Only `CONFIRMED` may receive `PASS`.
- If minimal validation is prohibited or unsafe and existing evidence cannot establish liveness, record `BLOCKED` and use `NEEDS-EVIDENCE` with the exact vendor-side check. Do not call the value invalid or reject it merely because responsible testing stopped.
- Confirmed revoked, invalid, fabricated, placeholder, or unrelated third-party values receive `INVALID` and remain rejectable. For a disabled account or client, require controls proving that the published artifact is owner-issued and tied to it. An account-state response produced before secret verification does not prove authentication.

After liveness, assess credential authority separately. Liveness proves that the
value is real; it does not prove Medium impact. Establish what the credential
actually authorizes from the bounded authentication differential, documented
scope or restrictions, safe metadata or introspection, the authority probes
above, and saved evidence. Do not run privileged operations or bulk reads merely
to measure authority; the bounded probes and owned-object exercise are how
authority is measured.

- Public client identifiers, client-intended keys, tightly origin- or API-restricted
  keys, and tokens whose only proven authority is low-value membership
  enumeration, low-cost quota use, or public-data access do not pass merely
  because they are live.
- Billing attribution alone is not credential compromise of a Medium account or
  tenant boundary. Grade the concrete abuse that is safely proven, including any
  material owner cost or service control, not the word `key` or `token`.
- Preserve a live credential finding when its safely established authority itself
  supports Medium or higher impact. Do not require or perform downstream data
  access, impersonation, or a privileged action.
- Record `Credential authority: <exact safely established permissions and
  restrictions>` and `Credential authority floor: PASS | REJECTED | BLOCKED | NOT
  A CREDENTIAL` in the gate record. Use `BLOCKED` only when liveness is confirmed
  but a vendor-side authority fact is truly required to decide the floor safely.

### SSRF researcher submission floor

Apply this only in P09 after all P07 and P08 evidence plus the available P8A result has been integrated. Earlier phases are allowed to preserve and escalate a Medium SSRF because they may still prove High or Critical impact. P09 owns the final value decision.

The researcher submits SSRF only when its honest final evidence-supported severity is High or Critical. If the final SSRF severity is Medium, Low, or Informational, use `REJECTED` and move it beneath `NA-DISPROVED/`, even when the vulnerability is technically real, the platform taxonomy honestly maps it to Medium, or the report has a clean reproduction. Record reason `ssrf_below_researcher_floor`.

This is a researcher submission policy, not a taxonomy rewrite. Preserve the exact honest Bugcrowd VRT leaf and priority or HackerOne weakness, CVSS, and technical severity in the private gate record and `DISPROVED.md`. State that the finding was rejected because final SSRF severity remained below the High researcher floor. Do not relabel a P3 or CVSS-Medium SSRF as Low merely to justify rejection.

Blindness is evidence context, not a separate automatic verdict. A blind or semi-blind SSRF may pass only if its demonstrated impact independently supports High or Critical. Internal callbacks, internal host or port reach, timing or status oracles, service identification, network mapping, and other Medium SSRF outcomes do not pass this floor merely because they are reliable or match a scored Medium taxonomy leaf. Conversely, do not reject a High or Critical SSRF merely because its proof uses an oracle, provided concrete evidence supports that final severity.

Record in `P09-TRIAGE-GATE.md`:

- `SSRF final technical severity: <Critical | High | Medium | Low | Informational>`
- `SSRF researcher submission floor: PASS | REJECTED`
- `SSRF floor basis: <exact proven impact and why it does or does not reach High>`

### Login CSRF and attacker-account session-swap floor

Apply this to login CSRF, OAuth callback substitution, session swapping,
attacker-account fixation, pre-hijacking, and any flow whose immediate result is
that the victim browser enters or retains an account controlled by the attacker.

Placing the victim into the attacker's account is not account takeover of the
victim. The authentication-boundary failure alone does not pass the researcher
submission floor. Grade only the demonstrated consequence after the swap and
count every required victim action. It may pass only when the complete normal
delivery path proves at least one Medium-or-higher consequence, such as:

- Material victim-entered private data becomes available to the attacker
- An unauthorized financial action or material purchase occurs
- A persistent credential or security-control change affects the victim
- The attacker gains access to the victim's existing account or protected records
- Another concrete confidentiality or integrity impact independently meeting the
  Medium floor occurs

An empty guest cart, attacker-owned support conversation, attacker-owned profile,
low-value account shell, or hope that the victim later enters useful data is below
the floor. Do not call attacker-account injection `account takeover`. Preserve the
honest technical classification and severity, then reject under reason
`session_swap_below_researcher_floor` when the proven induced consequence remains
below Medium.

Record:

- `Session-swap shape: YES | NO`
- `Victim account compromised: YES | NO`
- `Proven induced consequence: <exact result>`
- `Session-swap researcher floor: PASS | REJECTED | NOT APPLICABLE`

### Low-sensitivity read-only exposure floor

Apply a materiality check to every read-only disclosure after assigning the exact
honest platform taxonomy. A scored Medium taxonomy leaf does not by itself prove
that the exposed content meets this researcher's submission-value floor.

Assess the exposed fields, audience, affected population, aggregation and scale,
public adjacency, attacker usefulness, and realistic follow-on value. Titles,
timestamps, internal labels, behavioral or marketing segments, low-value profile
attributes, public-adjacent directory entries, non-secret application metadata,
and similar records are below the floor when no material private content or
concrete security consequence is proven. A field being undocumented or returned
by an internal endpoint does not make it sensitive.

Do not create a blanket rejection for disclosure. Credentials, authentication
material, private communications, financial records, identity documents, precise
addresses or location, sensitive customer content, and exposure whose scale or
aggregation creates concrete abuse value may pass at their honest severity.
Record why the actual content is or is not materially sensitive. When a technically
valid Medium disclosure fails only this researcher-value policy, preserve its
honest taxonomy and severity and reject with reason
`low_sensitivity_read_only_below_researcher_floor`.

Record:

- `Read-only disclosure: YES | NO`
- `Material sensitivity: <fields, audience, scale, aggregation, and attacker use>`
- `Read-only researcher floor: PASS | REJECTED | NOT APPLICABLE`

## Stage 1: prerequisite ledger

Before live request, write exact attacker starting state and every prerequisite:

- Authentication level and account role
- Victim cookie, session, bearer credential, token, link, or secret
- Victim UUID, object ID, tenant ID, email, wallet value, or other identifier
- Victim action or interaction
- Privileged, partner, reviewer, admin, employee, or internal role
- Device state, geography, payment, invite, hardware, KYC, or private access
- Provider logs, analytics records, CDN logs, proxy logs, support traces, browser sync, or internal systems

For each prerequisite, identify concrete public or normal-account acquisition proof. Researcher-owned victim and attacker accounts are valid test harnesses, but knowledge learned only by controlling victim account does not prove real attacker delivery.

Reject speculative acquisition:

- "Attacker already stole cookie or session" without vulnerability proving theft
- "XSS could steal it" without reproducible XSS that can access required value
- Redeeming valid bearer credential without proof attacker can obtain, predict, forge, or misdeliver it
- Copying opaque victim identifier from researcher-owned victim account without enumeration or leak
- Assuming access to third-party provider logs or internal systems
- Assuming victim device compromise, local malware, provider compromise, or another unproven vulnerability

### Production-realistic attacker delivery

Prove the complete delivery path available to an external attacker, not only the
vulnerable primitive inside a test harness. List every victim click, navigation,
import, approval, login, form entry, browser state, timing condition, and retained
application state required before impact occurs.

- DevTools console, CDP, direct RPC dispatch, locally edited storage, copied
  victim-only values, and manually constructed internal messages can reproduce a
  primitive but do not prove attacker delivery unless the report separately proves
  how the attacker causes the equivalent input through a normal reachable path.
- Deliberately importing attacker content, installing an attacker integration, or
  asking a trusted administrator or teammate to process attacker material is a
  victim interaction. Never describe it as zero-click or automatic.
- Count redirects, Back-button use, confirmation prompts, tab switches, reloads,
  and required stale or cached state. Test whether the path survives the normal
  navigation and reload behavior on which a real victim depends.
- Researcher-owned attacker and victim accounts are a valid safe harness. Actions
  performed only because the researcher controls the victim remain harness setup,
  not attacker capability.
- Reject when impact requires a contrived sequence with no credible production
  delivery, or unusual retained state that normal workflow clears. Use
  `NEEDS-EVIDENCE` only when one concrete external delivery fact is temporarily
  unavailable; an unproven speculative delivery path is `REJECTED`.

Record the shortest complete sequence as `Attacker delivery`, separately list
`Harness-only actions`, and state `Production-realistic delivery: PASS | FAIL |
BLOCKED`.

## Stage 2: fresh reproduction (local by default; live only by explicit scope)

Freshly reproduce the core claim by a permitted method: local or existing-evidence reproduction by default. Live reproduction only when official scope/rules explicitly permit that exact method on that exact asset, with operator-owned accounts/data, non-destructive minimal proof, and stopping once proven. If live permission is absent or ambiguous, do not reproduce live; use local/existing evidence, bound the claim, or record `NEEDS-EVIDENCE`/`BLOCKED`. Program stop-testing and do-not-access language is obeyed literally and never reinterpreted as permission to repeat or finish a proof.

1. Record UTC timestamp and exact target.
2. Use report's stated attacker starting state. Start logged out for unauthenticated report. Use only documented normal test account role for authenticated report.
3. Run each report command or PoC exactly as written, in order, including setup, exploit, controls, and impact confirmation.
4. Confirm current status code, response shape, authorization state, record counts or mutation result, and control behavior.
5. Repeat one safe core proof when needed to exclude transient cache, stale session, proxy artifact, or old data.
6. Save minimal fresh evidence under oldest evidence-bearing version, normally `../v1/evidence/`, using `p09-<date>-<short-name>.*`. Save only aggregate, redacted, or operator-owned-account evidence with minimal proving fields. Never preserve other people's data or unnecessary bulk sensitive data.
7. Clean temporary files containing sensitive data after aggregate or redacted evidence is written.

Use `mktemp -d` for scratch data. Do not use broad cleanup paths. Existing report snippets may write local files, so run them from scratch when safe and remove exact scratch directory afterward.

Every HTTP request needing `User-Agent` must use current Chrome 154 UA from `$YOUR_PROJECT_RULES`. Correct stale report UA before exact execution.

For direct request returning 403, apply required one-time <YOUR_PROXY_PROVIDER> retry, then one <YOUR_PROXY_PROVIDER> retry exactly as `$YOUR_PROJECT_RULES` directs. Do not mistake reputation block for patch.

If exact report command fails:

- Determine whether vulnerability stopped reproducing or command is stale, malformed, or inconsistent with saved evidence.
- Test minimal equivalent corrected command.
- If corrected command proves same bug, finding remains valid. Update report and `report-manual.md` with corrected command, then execute corrected text verbatim once more.
- If only materially different attack works, reassess title, impact, platform classification, severity, and report coherence.
- If no safe form reproduces, use `REJECTED` or `NEEDS-EVIDENCE` based on evidence below.

Do not claim reproducibility until every shipped snippet was executed verbatim successfully.

## Stage 3: security bug versus business behavior

Do not equate unauthenticated response with vulnerability automatically. Determine whether exposed action or data is intended public product behavior and whether implementation exceeds legitimate business need.

### Mandatory business-intent research

When an intended-behavior judgment could change verdict, severity, classification, or claimed affected scope, perform targeted public web research before deciding. Do not infer product intent from the report, endpoint name, common practice, product category, or personal intuition. Search the current product and exact feature, object, role, action, endpoint concept, and exposed field names where useful.

Check authoritative sources in this order:

1. Current program policy, scope notes, known issues, and explicit accepted or excluded behavior.
2. Official product documentation, help center, API or developer documentation, role and permission guides, feature pages, pricing or plan descriptions, privacy material, and relevant release notes.
3. The official public UI and normal documented workflow, tested with researcher-owned accounts at the relevant role or plan.
4. First-party client behavior, labels, access prompts, authentication directives, and sibling endpoint controls.
5. Only as supporting context, first-party staff statements or reputable third-party descriptions. These cannot override current program policy, current first-party documentation, or live controls.

Prefer current first-party sources. Record every material source in `P09-TRIAGE-GATE.md` with URL, page title, access date, exact quoted or closely paraphrased statement, and what it establishes. Save a bounded copy or screenshot in private evidence when the source is decisive or likely to change. If search results reveal relevant official documentation, open and read the source itself. Search-result snippets alone are not evidence.

Research the precise boundary, not merely whether the feature exists. Establish which actor or role may perform the action, which records and fields are intentionally visible, expected audience, object state, plan or tenant boundary, scale or pagination, and any consent or sharing prerequisite. Documentation that advertises a public directory, sharing feature, API, or action proves only that documented subset. It does not authorize hidden records, extra fields, bulk enumeration, another tenant's objects, inactive entries, internal identifiers, write access, or bypass of documented roles and consent. Conversely, lack of documentation alone does not prove a vulnerability.

Compare documentation, UI, and live behavior directly:

- `DOCUMENTED AND MATCHES`: same actor, role, data or action, audience, scope, and scale. This supports `BUSINESS DECISION / INTENDED` only when no meaningful security excess remains.
- `DOCUMENTED BUT EXCEEDED`: public purpose exists, but live behavior crosses a field, record, role, tenant, state, consent, write, or scale boundary. Classify `INTENDED BUT OVEREXPOSED` or `SECURITY BUG` based on the proven excess.
- `CONTRADICTED BY FIRST-PARTY MATERIAL`: live behavior conflicts with documented permissions, privacy promise, UI access control, or stated workflow. Treat that conflict as strong boundary evidence, then grade the concrete proven impact.
- `NOT DOCUMENTED`: intent remains unproven. Use live role controls and product context, but do not call behavior intended merely because no prohibition was found.
- `RESEARCH BLOCKED OR CONFLICTING`: one material intent fact cannot be resolved after bounded research. Use `UNCLEAR` and `NEEDS-EVIDENCE`, naming the exact fact and vendor answer required. Vendor silence is not a conflicting signal: when the live mechanic itself proves the excess (a write persisted onto a pre-existing object the caller never owned, fields returned that the caller never supplied, an action available below its documented role), classify `DOCUMENTED BUT EXCEEDED` or `SECURITY BUG` and state the intent inference in the report instead of parking the finding `UNCLEAR`. Reserve `UNCLEAR` for genuinely contradictory first-party material.

Do not let marketing language or a generic Terms of Service clause erase a concrete authorization boundary. Do not let one stale page override current live UI and newer official documentation. When first-party sources conflict, prefer the most specific and current source, record the conflict, and use `UNCLEAR` if it remains verdict-material.

Also check relevant implementation evidence:

- Official public UI and documented public workflow
- Client bundle usage and fields actually required by public flow
- Official public API, directory, store locator, documentation, or partner listing
- Program policy and explicit accepted behavior
- Authentication directives and sibling endpoint controls
- Difference between curated public fields and internal-only fields
- Data minimization, bulk enumeration, hidden records, billing fields, internal IDs, operational emails, inactive/test entries, or sensitive state
- Whether response enables unauthorized read/write beyond intended role
- Whether control request proves genuine boundary, not input validation or null-session crash

Classify honestly:

- `SECURITY BUG`: live behavior crosses authorization, confidentiality, integrity, or trust boundary beyond legitimate public need.
- `INTENDED BUT OVEREXPOSED`: public function exists, but live response exposes materially more records, fields, scale, or actions than business purpose needs. This can still be valid security bug. Grade only excess exposure.
- `BUSINESS DECISION / INTENDED`: same records, fields, action, and scale are intentionally public or authorized, with no meaningful excess security impact. Reject.
- `UNCLEAR`: one concrete business-intent or scope fact is unavailable. Use `NEEDS-EVIDENCE`, not speculation.

### Self-only state and business-control bypasses

Do not treat a control bypass as reportable merely because the product accepts a
state the attacker can already create or change on their own account. This
includes KYC or age fields, pending application records, profile attributes,
attacker-owned carts or conversations, account shells, and other self-owned state.

Research the documented purpose of the control and prove the downstream system
that trusts the bypassed state. A self-only change may pass only when it causes a
concrete unauthorized consequence meeting the submission floor, such as consumed
entitlement, external financial loss, completed compliance or identity approval,
trusted verification displayed to others, cross-user or cross-tenant effect, or
access to a protected product or action. A pending flag, editable local field,
unapproved record, or hypothetical later review is not enough.

Record `Self-only state: YES | NO`, `Downstream trust consumer: <system and
evidence, or NONE>`, and `Concrete consequence: <result, or NONE>` in the gate
record. Apply intended-behavior research to the exact downstream boundary, not
only the input endpoint.

Internal errors alone are not proof of missing authorization or current data exposure. Future refactor risk, best-practice hardening, or hypothetical sensitive response cannot increase current severity.

## Stage 4: brutally honest classification and severity

Choose exact entry from selected platform catalog. For Bugcrowd, scored VRT priority is authoritative for severity. A `priority: null` leaf uses concrete proven impact with clear rationale. For HackerOne, choose highest severity directly supported by fresh proof. Do not preserve prior rating for convenience. Do not inflate and do not reflexively downgrade.

1. Search `{{classification_catalog_path}}` for exact matching entry. Bugcrowd requires one complete leaf. Use closest honest leaf only when no exact semantic match exists, and say so. HackerOne uses exact weakness name plus its CWE, CAPEC, LLM, or ASI identifier.
2. Apply platform-specific severity rules from scope or report requirements when available.
3. Grade only current proven impact and reachable records/actions.
4. Account for authentication, privileges, victim interaction, attacker-controlled prerequisite, reliability, scale, sensitivity, and business impact.
5. Exclude unproven downstream chains, heuristic populations, future code changes, latent resolvers, and capabilities attacker already owns.
6. Distinguish business contact data from proven private personal data. Quantify only classifications evidence establishes.
7. Record why neighboring severity above and below are wrong.

Bugcrowd scored-leaf mapping is mandatory and has no contextual override:

- P1 = Critical
- P2 = High
- P3 = Medium
- P4 = Low
- P5 = Informational

Never claim High for P3, Medium for P2, or any other scored-leaf mismatch. If proven behavior appears to warrant another rating, select a different scored VRT leaf only when its definition honestly matches. If best exact or closest honest VRT leaf has `priority: null`, keep it and derive severity from current proven impact. Gate record must include `VRT priority: null`, `VRT match: exact` or `closest-honest`, and a concrete `Severity basis` explaining affected boundary, attacker prerequisites, and demonstrated impact. Null priority alone is not a blocker. Never substitute a less honest scored leaf. HackerOne remains evidence-based and does not use Bugcrowd null-priority logic.

Valid severity values and folder prefixes:

- `Critical` and `CRITICAL-`
- `High` and `HIGH-`
- `Medium` and `MEDIUM-`
- `Low` and `LOW-`
- `Informational` and `INFO-`

Submission floor is Medium. Still assign honest evidence-supported severity, but any final Low or Informational finding must receive `REJECTED`, red colour, and `NA-DISPROVED/` disposition. Record technically valid primitive in gate record without preparing it for submission. Do not use `NEEDS-EVIDENCE` merely because proven severity falls below Medium.

SSRF is the explicit class-specific exception to that global floor. Its researcher submission floor is High. A final Medium SSRF is `REJECTED` under `ssrf_below_researcher_floor` after honest classification, even when Bugcrowd VRT assigns P3 or HackerOne CVSS falls in the Medium band.

Session swaps and low-sensitivity read-only disclosures also have explicit
researcher-value checks in Stage 0. Apply those after honest taxonomy and severity.
A technically Medium result can therefore be rejected without being relabeled
Low. Confirmed credentials also require an authority assessment; liveness alone
does not establish Medium impact.

Pure DoS remains `REJECTED` even when taxonomy rates it Medium, High, or Critical. Submission policy is independent from technical severity.

## Stage 5: correct valid report

For a valid finding that passes the global and every applicable class-specific or
researcher-value floor, correct current report in place before pass. This includes
non-SSRF findings at Medium, High, or Critical only when any session-swap,
read-only-disclosure, credential-authority, and other applicable checks pass, and
SSRF findings at High or Critical:

- Set classification field required by `{{report_format_path}}` to exact best catalog entry.
- Set `## Severity` from Bugcrowd VRT priority when scored. For Bugcrowd `priority: null`, set it from concrete proven impact and document rationale. HackerOne remains evidence-supported under HackerOne rules.
- For HackerOne, calculate requested CVSS version from proven path, add exact vector and score under `## CVSS`, and make score band match `## Severity` and folder prefix.
- For HackerOne, write standalone `## Impact` at report end. Keep it out of Description content and do not duplicate Summary, reproduction, or fix text.
- Rewrite title to impact-first platform pattern so vulnerability class, exact component, and strongest proven attacker outcome stand alone.
- For HackerOne, rewrite Summary as three to five short sentences, normally 60 to
  100 words and never above 130. Lead with attacker outcome, then state broken
  boundary, affected scope, and material exploit conditions or limits. Do not add
  a freshness sentence or evidence-log paragraph.
- Narrow or strengthen remaining platform-required impact or Summary text to fresh proven result.
- Rewrite affected prose holistically after any revision or escalation. Never
  append one paragraph per attempt. Business Impact or HackerOne Impact is a
  triage decision summary: target 50 to 100 words and hard maximum 130.
  Prerequisites is a scan-friendly setup list: target 50 to 100 words and hard
  maximum 150. Preserve full proof in Reproduction and private evidence, not in
  essays.
- Remove duplicated proof, raw evidence-path inventories, exhaustive field lists, HTTP detail, negative-result matrices, remediation discussion, and test history from Impact and Prerequisites unless one concise fact is required to establish severity or reproduce the finding.
- Write like a researcher explaining the issue to a triager, not like a laboratory
  log. Remove reproduction dates, exact byte counts, hashes, full identifiers, raw
  HTTP statuses, response timing, and test-history metadata from Summary, Business
  Impact, and HackerOne Impact. Keep them in PoC output, reproduction results,
  screenshots, or private evidence. A concise business-scale count may remain when
  it changes severity; proof metadata does not.
- Compress the whole public report for triage. There is no minimum. Target 500 to
  1,000 words and fail every report above 1,500 words. The report-writing agent
  cannot grant itself a length exception. Manual researcher review is required
  before any report above that limit can proceed.
- Give each fact one home. Summary is the decision overview. Proof of Concept or Fastest proof is the decisive action. Steps contain setup and executable actions. Impact contains consequences and limits. Recommended Fix contains remediation. Archive holds alternate paths, exhaustive controls, failed attempts, and test history.
- Integrate each escalation delta into one most relevant public section. Do not
  repeat a delta across Summary, Reproduction, Impact, and Recommended Fix. Keep a
  secondary result private unless it changes severity, the core attacker path, or
  a material limitation.
- When an attached one-command PoC proves the complete chain, make it the primary
  public reproduction. Steps may explain setup, invocation, expected result, and
  the decisive request, but must not restate the script command by command. More
  than three public shell blocks alongside an invoked `.py` or `.sh` PoC fails.
- Keep no more than six public screenshots by default. Seven to ten are allowed
  only for genuinely multi-stage proof and require a specific private
  `- Screenshot count exception: <reason>` in `P09-TRIAGE-GATE.md`. More than ten
  cannot pass. Move superseded, alternate-path, and duplicative captures to
  `archive/`. Existing screenshots never justify retaining a public proof branch.
- Reconcile Prerequisites against the exact state used by the successful proof. Remove any claimed account, role, free seat, token, victim action, environment, or timing requirement that the passing proof did not need. Add any load-bearing condition the proof did need.
- Remove unsupported counts, personal-data classification, latent resolver impact, speculative chain, and intended public subset from security claim.
- Preserve honest scoping note where useful.
- Correct every broken or stale reproduction snippet. Execute it verbatim only by a permitted method: local by default; live only under explicit official permission for that exact method and asset, operator-owned accounts/data, minimal non-destructive proof, stop once proven.

**Triage-replicability checks. Apply every one. Each corresponds to a defect that
has shipped in a real submitted report.**

1. **Fastest proof exists and runs.** Report must open Reproduction with the single
   lowest-friction action that returns the decisive observation, and you must
   execute it verbatim. Put actual runnable command or exact click sequence inside
   Fastest proof, followed by matching inline screenshot. A summary such as "run
   steps 2 through 5" plus screenshot is not a fastest-proof block. If decisive
   command currently sits at step 3 or later, copy or promote it. If no single action
   can prove bug, include shortest honest command sequence here, not only reference
   to later steps.
2. **Prerequisites block exists** and covers accounts and how triage obtains them,
   tooling binaries and load-bearing flags, environment (VPN, IP allowlist, geo,
   residential egress, WAF), timing windows, side effects, and what the attacker
   does not need. Missing environment facts are the most expensive omission in this
   format: they produce a "not reproducible" verdict on a working bug. If your own
   reproduction needed a VPN, a proxy, a specific geo, or a <YOUR_PROXY_PROVIDER>/<YOUR_PROXY_PROVIDER> retry,
   that fact belongs in Prerequisites.
3. **Every step is an action.** Move scale arguments, enumerability analysis, data
   tables, remediation advice, negative-results discussion, and "no action needed"
   asides out of the numbered list into Business Impact or an unnumbered note.
4. **Every claim-bearing step carries a command.** If a step asserts a response and
   shows only a screenshot, either add the request or delete the claim.
5. **No step exceeds roughly 60 words of prose.** Longer means explanation crept
   into a direction. Split it or move the prose out.
6. **Substitution is stated per value.** Every researcher-owned email, handle, org
   or tenant ID, object ID, and hosted PoC hostname carries an explicit swap
   instruction at or before first use.
7. **No step is pinned to perishable state** without a fallback. Bundle hashes,
   "current newest" IDs, rolling content windows, promo campaigns, and live
   third-party records must be harvested by an earlier step or carry an
   "if this returns empty, pick any value from step N" line.
8. **No blind write-back.** A step that writes to a real record must read current
   state first, or state exactly what the safe value is and why.
9. **Screenshot references render, and images match the shipped commands.** Only
   `![caption](screenshots/NN-name.png)`. Reject `<!-- SCREENSHOT: ... -->`,
   `**Screenshot:** \`path\``, and `See \`path\`` prose references. Every referenced
   path must resolve and every PNG retained in `screenshots/` must be referenced.
   Move extra captures to `archive/`. Any image whose
   command you corrected in this stage must be re-captured, not reused. Inspect
   full browser UI, not page content alone. Reject unrelated tabs, windows,
   programs, targets, prior hunts, profile labels, inboxes, URLs, accounts,
   crash-restore prompts, password-manager UI, downloads, permissions, extensions,
   and notifications. Browser captures use exactly one target tab plus docked
   DevTools only when needed. Multiple visible tabs pass only when tab state is
   required proof and every tab belongs to same finding.
10. **Attachment names match disk exactly.** A report naming `capture.har` while
    file is `capture-final.har` sends triage looking for something that does not exist.
11. **No video anywhere.** Remove any `## Video PoC` section, watch-the-video
    callout, `poc.mp4` reference, and stated duration.
12. **User-Agent is current Chrome 154** in every command.
13. **Attached script, when one exists, is presented as a co-equal path** in the
    Reproduction preamble, is safer than the prose it replaces, prompts for the
    triager's own credentials rather than embedding researcher credentials, and
    exposes host or limit overrides. For data-exposure proof, default execution
- Data-exposure proof uses operator-owned records and redacted/minimal fields by default. Never display, screenshot, attach, or ship other people's unmasked records to prove leakage; use operator-owned canary records, field names, counts, and redacted evidence. Exact values only for operator-owned test data where disclosure is safe and necessary.
    an explicit opt-in mode masks them locally. Report and script help give exact
    masked-mode command. Execute default full mode verbatim once.
14. **Researcher-hosted PoC infrastructure becomes durable.** Read
    `$YOUR_HELPERS_ROOT/your-poc-runtime.md`. Every hosted dependency must have a
    private `archive/POC-RUNTIME.json`, exact finding binding, attached server,
    redeploy instructions, and host override. Promote each temporary deployment
    through the managed runtime control API. PASS requires process supervision plus fresh
    external semantic health check, not one successful page load. Report with no
    hosted dependency still writes `{"required":false,"deployments":[]}`.
    For DNS rebinding, prefer verified `your-rebinding-service` with bounded retries. Require a
    deterministic server fallback accepting triage-owned `REBIND_BASE` unless
    another self-contained deterministic path exists. Launch fallback locally on a
    safe test port and verify expected answers. Verify both encoded IPs, exact
    hostname, expected signal, and cleanup. This portable shape
    is `required:false`, and every research-time DNS listener must be stopped. Do
    not pass a report dependent on manual researcher-operated DNS because managed
    runtime does not yet support UDP port 53 or DNS semantic health.
15. **Public prose uses plain triage language.** Name each account, record, data
    item, object, and state directly. Reject testing shorthand such as `fixture`
    or `fixtures`. Replace it with concrete wording such as `test account you own`,
    `controlled test record`, or `seeded test data`. Literal endpoint, field, or
    filename values may retain the word inside inline code with a plain explanation.
- Replace internal phase labels in public variables and generated test resource names with semantic names. `p10OrgId`, `p10ApiKey`, `p10KeyId`, and `p09-revocation` are invalid public names even when snippets work.
- For every interactive or hidden input, state exact triage-owned source, expected value, invisible behavior when applicable, and Enter or submit action before input.
- Do not over-redact disposable program test evidence. Researcher-owned target test
  account emails, usernames, OTPs, target-issued cookies, sessions, tokens, API
  keys, and target object identifiers may remain visible when they clarify
  reproduction or impact. Hide every password and every researcher-infrastructure
  secret. Never place mailbox keys, hosted-service or SSH keys, VPN, proxy, cloud,
  control-plane, personal, shared, or production credentials in public artifacts.
- Do not mask impact-bearing values in bounded data-exposure proof. Show up to three
- Data-exposure proof uses operator-owned records and redacted/minimal fields by default. Never display, screenshot, attach, or ship other people's unmasked records to prove leakage; use operator-owned canary records, field names, counts, and redacted evidence. Exact values only for operator-owned test data where disclosure is safe and necessary.
  and state that output is complete. Masked field shapes, stars, hashes, or counts
  alone do not prove target disclosed sensitive value. Use aggregate counts only
  for scale beyond three records.
- Correct over-hidden attached helpers before PASS. Use visible input for target
  test account email, username, and OTP unless concrete report-specific reason
  requires hiding them. Use hidden input for password. Never make worker inject
  private mail-store key or another researcher-infrastructure secret through
  recorded browser, DevTools, terminal, or device surface.
- Update existing `report-manual.md` or `archive/report-manual.md` to same final
  commands and expectations. Create root `report-manual.md` only when neither
  exists. It remains source material for the private capture runbook.
- Update stale User-Agent values to Chrome 154.
- Preserve required report format and remove internal-only TLDR before pass. For Bugcrowd, the exact marked Internal Reference CVSS block may be retained as private comparison data or removed for submission-facing source. Submission bundling strips any retained block from every public artifact.
- Replace every screenshot placeholder with a genuine PNG captured from the final
  command or action. Caption names account, action, visible result, capture surface,
  and producing snippet. A report with any remaining placeholder is not ready for
  PASS handoff.

Then synchronize finding folder severity automatically. Severity change within submission floor is housekeeping, not rejection. Do not run pass rename flow for final Low or Informational findings. Preserve current finding basename and use rejected archive flow.

```bash
VERSION_NAME="$(basename "$PWD")"
FIND_DIR="$(dirname "$PWD")"
CURRENT_FINDING="$(basename "$FIND_DIR")"
DIG_ROOT="$YOUR_DIG_ROOT"
SLUG="${CURRENT_FINDING#*-}"
FINAL_FINDING="<FINAL-SEVERITY-PREFIX>-$SLUG"
if [ "$CURRENT_FINDING" != "$FINAL_FINDING" ]; then
  DEST="$DIG_ROOT/$FINAL_FINDING"
  test ! -e "$DEST" || { printf orange > "$FIND_DIR/.dscolor"; echo "P09_RENAME_COLLISION: $DEST"; exit 42; }
  cd "$DIG_ROOT"
  mv "$FIND_DIR" "$DEST"
  cd "$DEST/$VERSION_NAME"
fi
```

Never overwrite destination. If command reports `P09_RENAME_COLLISION`, stop PASS
preparation, write `BLOCKED.md` and final gate record for `NEEDS-EVIDENCE`, keep
finding in place and orange, then continue to Final output for notification and
completion hook. After successful rename, all final paths and colour writes must
use new folder.

## Stage 6: submit-ready proof package

Run only after Stages 0 through 5 establish a PASS candidate. P09 captures and
validates final screenshots now. No later manual screenshot phase exists.

### 6A. Confirm the proof shape is the fastest one for triage

Choose by how much state the proof carries, not by vulnerability class, exactly as
`{{report_format_path}}` specifies:

1. One request, no state: inline command only, nothing attached.
2. Two to four requests, no value carried between them: inline sequence, or one
   `fetch()` in an already-authed tab.
3. Five or more requests, or a value carried step to step, or a loop, or an OOB
   listener: attached `poc.py`/`poc.sh`, with the decisive request still shown
   inline.

Do not choose a surface because it is easier to automate, and do not force a
browser repro onto a finding that is naturally a terminal one or the reverse. A
browser paste is usually fastest for an authenticated bug because the session rides
along. A single unauthenticated command is fastest when no session is needed.
Record the reason for a device-only or terminal-only selection. Where an awkward
step is unavoidable, ensure the report explains why in one clause.

### 6B. Account portability

P09 verification happens in this finding-scoped worker. A warmed browser profile
is not a deliverable and final report must remain portable to triage-owned state.

Do not create platform-domain accounts unless official rules explicitly permit account creation for testing and Stages 0 through 5 have independently proven the report and established a PASS candidate with existing operator-owned accounts or unauthenticated proof. For an authenticated PASS candidate, prepare only the operator-owned accounts the permitted proof actually needs.

- Bugcrowd: `<PLATFORM_ALIAS_BASE>+<unique>@<BUGCROWD_ALIAS_DOMAIN>`
- HackerOne: `<PLATFORM_ALIAS_BASE>+<unique>@<HACKERONE_ALIAS_DOMAIN>`

Never use bare `<PLATFORM_ALIAS_BASE>` addresses. Both alias domains forward to `$YOUR_FORWARDED_INBOX`; filter verification mail by expected subject and request timestamp. Create equivalent platform-alias accounts only now, reproduce the claimed attacker path and controls with them, and capture the final submitted evidence from those accounts when the attempt succeeds.

Platform aliases are not a PASS prerequisite and never justify evading identity controls. Create a platform-domain account only if official rules explicitly permit account creation and that identity route; otherwise use existing operator-owned accounts or record the limit. Do not retry through profile, egress, captcha-solver, social, or alias fallbacks to obtain branding or access.

Fallback requirements:

- The catch-all account must be operator-owned, equivalent in role, tier, state, and affected path, and sufficient for every submitted claim and control. Login-verify it only if authenticated live testing is explicitly permitted; otherwise state the verification limit.
- Use genuine catch-all screenshots and evidence. Never retain missing platform-alias screenshot references or placeholders.
- Record the alias domain, exact failure class, attempt count, timestamps, and catch-all equivalence in `P09-TRIAGE-GATE.md` and `archive/REPRO-RUNBOOK.md`.
- Add a short neutral note to `report.md` prerequisites or supporting material: final reporter validation used a researcher-owned catch-all because account creation, verification, or provisioning with the relevant platform researcher alias did not complete. State the exact failure without implying the vulnerability depends on that alias. Tell triage to use any mailbox they control.
- Mark Accounts ready and email policy compliance `PASS (CATCHALL FALLBACK)` when all fallback requirements pass. The platform-alias failure alone must not produce `NEEDS-EVIDENCE`.
- Use `NEEDS-EVIDENCE` only when neither the platform alias nor an equivalent catch-all account can provide repeatable final proof, or when the catch-all differs in a load-bearing role, tier, state, or behavior.

Do not reject or block a valid finding solely because earlier phases correctly used catch-all accounts or the target did not accept the platform alias. Fully unauthenticated reports require no account and must not create one only for platform branding.

- Prepare every researcher-owned account required for repeatable verification only
  after Stages 0 through 5 establish a PASS candidate. Reuse valid account when
  role and state match. Create new self-service account when required and allowed.
- Verify every account can be logged into from a fresh browser by retrieving
  its username and password ephemerally from the named operator vault entry, or
  document the exact OAuth/MFA path and vault entry name when password login is
  impossible. Never record the values.
- Confirm the report tells triage how to obtain each account itself, not just which
  account the researcher used. A signup URL, tier, and any geo or verification
  requirement. If an account cannot be self-registered, the report must say so
  plainly and say what the program must provide.
- Never store researcher test credentials in `archive/REPRO-RUNBOOK.md` or any
  other file, archive, log, screenshot, or report, even though the runbook is
  internal and never submitted. The runbook names only the operator vault entry
  (for example `vault: bloodpack/<target>/account-a`) and the steps for triage
  to recreate its own disposable account.
- Never put a password, OTP, token, cookie, API key, TOTP seed, or recovery
  code in `report.md`, screenshots, public PoC attachments, terminal history,
  or private artifacts. Use vault-reference placeholders and redact credential
  headers before saving evidence.
- If registration, login, role setup, mailbox access, MFA, payment, KYC, invite,
  or device state cannot be made repeatable with either the preferred platform
  alias or an equivalent catch-all fallback, use `NEEDS-EVIDENCE`.
- After any permitted live proof and capture, restore operator-owned accounts and test objects to their prior state where possible, remove operator-owned test artifacts, and stop. Do not touch other people's accounts or objects.
  documented verification start state. Verify login, roles, relationships, object
  state, and reusable inputs once. Replace consumed one-time links, tokens, or
  accounts. Do not hand researcher a post-exploit or non-repeatable state.
- Never make report reproduction depend on reacquiring server browser profile,
  cookies, local storage, or terminal history.

### 6C. Runtime input provenance

For every pasted command, snippet, URL, email, ID, token, key, cookie, object
reference, or state value, answer before its first use:

1. Where P09 obtained it during verification.
2. Where triage obtains its equivalent.
3. Whether source is visibly shown or described because it must remain private.
4. Which account or role owns it.

Safe browser-accessible values must be acquired in ordered runbook steps before
use. Never start with an unexplained copied value. Where a value flows between
snippets, confirm the report chains it through storage or a printed `export` line
rather than asking anyone to copy an identifier by hand.

### 6D. Final screenshot set

P09 owns the authoritative screenshot set. **Re-capture anything whose command you
corrected in Stage 5**, because a corrected command with an old image ships proof
that does not match the shipped steps.

- Capture genuinely, with the approved tooling only. Never generate, paint,
  recreate, mock, or reconstruct an image:
  - Terminal: `your-terminal-capture "<exact report command>" screenshots/NN-name.png`.
    Visible command must match one complete public report shell fence exactly.
    Never prepend `cd`, environment setup, wrapper, or harness plumbing unless
    exact text is part of public snippet. Never expose workstation paths,
    `$YOUR_BROWSER_HOME/`, `.hunt-runs`, `your-hunt-run`, `your-hunt-tracker/recon`, or another
    internal path. When script needs relative files, prepare private directory and
    use `your-terminal-capture --cwd "$PRIVATE_DIR" "./poc.sh" ...`; `--cwd` changes execution
    context without changing visible command. Prompt shows working-directory
    basename, so make final directory neutral, such as `proof`; never expose `p09-*`
    or another internal phase label there. Terminal caption must say terminal
    or shell. Require SHA-bound `terminal-capture-v1` provenance and visually
    compare command shown in PNG with public snippet before PASS.
  - Browser or DevTools: `your-browser-capture <profile-N> screenshots/NN-name.png
    [--devtools] [--crop-devtools|--crop-page]` on the profile leased for this
    finding
  - A Console command with its output: `your-console-capture <profile-N> "<js>" --clear
    --expect-text "<decisive visible result>"`, then `your-browser-capture <profile-N>
    screenshots/NN-name.png --devtools [--crop-devtools]`. Console PoCs always
    require genuine docked DevTools. Never use `your-terminal-capture`, `--no-devtools`, an
    in-page proof panel, or another surface as substitute Console evidence.
    Some targets replace `console.log` with a no-op. When helper reports this,
    update final report snippet and attachment to emit decisive output through
    native `console.warn` or `console.dir`, then rerun same genuine DevTools flow.
  - Received mail: `your-mail-viewer --to <addr>` then `your-page-capture <local-url>
    screenshots/NN-name.png`
  - Native findings: real device capture
- Cover at minimum the low-privilege starting state, the decisive result, and the
  control that shows the boundary exists.
- Reference every capture as `![caption](screenshots/NN-name.png)` and nothing
  else. Caption states account or role, action, which snippet produced the output,
  and what triage should be looking at.
- Data-exposure proof uses operator-owned records and redacted/minimal fields by default. Never display, screenshot, attach, or ship other people's unmasked records to prove leakage; use operator-owned canary records, field names, counts, and redacted evidence. Exact values only for operator-owned test data where disclosure is safe and necessary.
  available, plus honest total scale. Never capture more records than proof needs.
- Data-exposure proof uses operator-owned records and redacted/minimal fields by default. Never display, screenshot, attach, or ship other people's unmasked records to prove leakage; use operator-owned canary records, field names, counts, and redacted evidence. Exact values only for operator-owned test data where disclosure is safe and necessary.
  Exact values are shown only for operator-owned canary/test data where safe and necessary; other people's data stays redacted or uncollected.
  third-party value is decisive; field names, stars, hashes, or counts alone are
  insufficient. State that values are shown exactly as returned. Minimize by
  limiting records and projecting only impact-bearing fields with real commands
  such as `jq`, never by masking those fields or painting, editing, or
  reconstructing image. Passwords and researcher-infrastructure secrets remain
  prohibited.
- Every PNG retained in `screenshots/` referenced; every reference resolving;
  screenshot count within six by default or ten with a justified multi-stage
  exception.
- **If capture fails, retry only through same required genuine surface.** For a
  Console PoC, retry `your-console-capture`, use another real DevTools frontend input
  method, capture full docked DevTools instead of cropped DevTools, or use
  native `console.warn` or `console.dir` when target suppresses `console.log`.
  Update shipped snippet to match capture. Otherwise use `NEEDS-EVIDENCE`.
  Terminal output and in-page panels never satisfy Console
  evidence. For browser-only or native proof, retry that same real surface. Never
  fabricate an image. Keep finding active with `NEEDS-EVIDENCE` and exact blocker
  when required surface cannot be captured. Never PASS with substitute evidence,
  placeholder, or missing decisive image.

### 6E. Private capture runbook

Write `archive/REPRO-RUNBOOK.md`, mode `0600`, with exact structure:

```markdown
# Private Reproduction Runbook

Status: READY
Verification environment: SERVER

## Preconditions

- Required accounts: <count>
- Roles: <ATTACKER/VICTIM or ACCOUNT A/ACCOUNT B>
- Access tiers: <free, trial, paid, admin, other>
- Tooling: <exact binaries and versions>
- Environment: <VPN, geo, residential egress, WAF behaviour, or NONE>
- Timing windows: <exact, or NONE>
- Mailbox/MFA/device needs: <exact>
- Account email policy: <CATCHALL | BUGCROWD-ALIAS | HACKERONE-ALIAS | CATCHALL-FALLBACK, plus platform-alias attempt and exact fallback reason>
- Victim interaction: <exact or NONE>
- Attacker does not need: <important absent access>
- Side effects and revert: <exact, or NONE>
- Server profile dependency: NONE

## Account Inventory

### <ATTACKER ACCOUNT | VICTIM ACCOUNT | ACCOUNT A | ACCOUNT B>

- Login URL: <exact>
- How triage obtains an equivalent: <signup URL, tier, requirements>
- Account label: <ATTACKER | VICTIM | ACCOUNT A | ACCOUNT B>
- Email policy compliance: <PASS | PASS (CATCHALL FALLBACK), with platform-alias attempt result when fallback was used>
- Vault entry: <vault: bloodpack/<target>/<account-label> | NOT REQUIRED (OAuth/passwordless); entry name only, never the username or password value>
- Role and tier: <exact>
- MFA/OTP source: <method plus operator vault entry name only; never a TOTP seed, recovery code, or live OTP>
- Starting state: <exact>

Use `Account requirement: NONE` when report is fully unauthenticated.

## Runtime Input Provenance

| Input | First used | Researcher source | Triage source | Owner |
|---|---|---|---|---|
| ... | ... | ... | ... | ... |

## Capture Steps

1. <account label, exact URL, click/paste/action>
   - Copy from: <exact source>
   - Paste/run: <exact report Snippet N or action; terminal captures must use
     exact public shell fence with no visible harness wrapper>
   - Expected visible result: <exact>
   - Screenshot needed: <exact capture instruction or NONE>

## Expected Impact

- Strongest visible proof: <exact>
- Representative records or state: <exact>
- Control comparison: <exact>

## Final Package Checklist

1. Confirm final stills exist under `screenshots/` with stable descriptive filenames.
2. Confirm report contains no `![SCREENSHOT NEEDED: ...]()` placeholder.
3. Confirm every screenshot uses `![caption](screenshots/NN-name.png)` and nothing
   else. Never use an HTML comment, a bold label, or a prose reference.
4. Confirm every referenced screenshot path resolves, every retained PNG decodes,
   and every PNG in `screenshots/` is referenced. Move extra captures to
   `archive/`.
5. Confirm report has no screenshot placeholders, broken attachment paths,
   passwords, or researcher-infrastructure secrets.
6. Verify final report, screenshots, and attachments are ready for platform
   upload.

## Reset and Cleanup

1. <exact reset>
```

Every runbook step must match final `report.md`. Report tells triage how to recreate and use its own disposable accounts.
Runbook substitutes vault entry references and exact non-secret values only;
credential values are retrieved ephemerally from the operator vault at runtime
and never written down.

### 6F. Clean layout and ready-queue handoff

Keep only submission material at version root:

```text
vN/
  report.md
  screenshots/
    NN-descriptive-name.png
  <report-linked public attachments only>
  archive/
    P09-TRIAGE-GATE.md
    P09-SUBMIT-READY.json
    REPRO-RUNBOOK.md
    report-manual.md
    ESCALATION-LOG.md
```

`archive/` is private and never submitted. Move other drafts, logs, and internal
files beneath `archive/`; preserve report-linked public attachments at root.

After gate record is final, keep colour blue and run:

```bash
python3 $YOUR_HELPERS_ROOT/bin/p09-submit-ready.py "$PWD" \
  --workspace-root "$YOUR_WORKSPACE_ROOT" \
  --target "{{target_norm}}"
```

Helper validates package and atomically moves whole finding to:

```text
$YOUR_READY_ROOT/<finding>/
```

Helper enforces the mechanical parts of the Stage 5 checklist: fastest-proof block
present, Prerequisites block present, screenshot references render and resolve,
every retained PNG referenced, named attachments exist, no video reference or duration, and
current Chrome UA. It also records public word and shell-block counts, fails every
report above 1,500 words, fails excessive manual shell blocks beside an attached
runnable PoC, and enforces six screenshots by default with a hard maximum of ten
for specifically justified multi-stage proof. For
Bugcrowd it also resolves exact VRT leaf and blocks any
VRT/report/gate/folder severity mismatch. A `priority: null` leaf passes only with
explicit exact or closest-honest match and concrete impact-based severity rationale. A failure names the exact rule. Fix the report, do not work
around the helper.

Helper writes purple only after validation and successful move. Do not write
purple before helper. Do not move manually when helper fails. Keep finding blue,
fix exact failure, and rerun helper.

## Verdicts

Write `P09-TRIAGE-GATE.md` for every verdict. On a rerun, update
`archive/P09-TRIAGE-GATE.md` in place when it already exists instead of creating
a colliding root copy. Helper writes `P09-SUBMIT-READY.json` after validation.

### PASS

Use only when bug reproduces live, production-realistic attacker delivery and the
full attacker path are proven, behavior is security-relevant rather than fully
intended, highest independently proven impact is not pure DoS, corrected report
matches exact proof, and every applicable researcher submission floor passes.
Non-SSRF findings require final Medium, High, or Critical severity plus any
applicable session-swap, read-only-disclosure, and credential-authority floor.
SSRF findings require final High or Critical severity.

Actions:

1. Correct report, manual, platform classification, severity, title, impact, snippets, and folder prefix.
2. Remove `BLOCKED.md` only when first heading shows it was created by prior P09 gate. Preserve unrelated blockers.
3. Prepare portable researcher accounts, restore verification baseline, and write full private reproduction runbook.
4. Capture and validate complete final screenshot set. No placeholders remain.
5. Normalize archive layout and scan public artifacts for password or
   researcher-infrastructure secret leakage.
6. Finalize decision record with fresh evidence, corrections, account readiness,
   baseline state, runbook, screenshot plan, and exact destination.
7. Run deterministic ready-queue helper while finding remains blue. It moves
   whole finding out of `dig/` and writes purple only after success.
8. Continue to Final output.

Before step 7, call managed PoC promote endpoint for every finding. Pass every
declared deployment, or `"deployment_keys":[]` when `required:false`.
If promotion, ownership check, or semantic health fails, use `NEEDS-EVIDENCE`.
Do not PASS a required PoC still marked `temporary`, `suspended`, unhealthy, or
unowned. P09 promotion removes temporary expiry and keeps deployment online until
report archive, delete, explicit close, self-duplicate, or terminal platform state.
The promote endpoint also releases every finding deployment omitted from final
`POC-RUNTIME.json`; verify its `superseded_cleanup_requested` result. Final
manifest is authoritative. Do not leave intermediate or superseded PoCs online.

### REJECTED

Use only when fresh evidence proves one of these:

- Core behavior no longer reproduces after safe retries and command correction
- Required attacker prerequisite has no proven public or normal-account acquisition path
- Behavior is fully intended business behavior with no meaningful excess exposure or unauthorized boundary
- Asset or demonstrated action is out of scope
- Claim is technically false, control disproves it, or impact is only theoretical hardening
- Honest final evidence-supported severity is Low or Informational, below Medium submission floor
- Finding is SSRF whose honest final severity is Medium, Low, or Informational, below the High SSRF researcher submission floor
- Login CSRF or attacker-account session swap has no demonstrated Medium-or-higher induced consequence
- Read-only exposure contains only low-sensitivity or public-adjacent information with no material confidentiality or concrete attacker value
- Live credential's safely established authority remains below Medium impact
- Complete external attacker delivery depends on harness-only actions, speculative acquisition, or a contrived production-unrealistic victim sequence
- Self-only state or business-control change has no demonstrated downstream trust consumer or unauthorized consequence meeting the floor
- Highest independently proven impact is pure denial of service or availability degradation, excluded by researcher submission policy regardless technical severity

Actions:

1. Write decision record.
2. Write `DISPROVED.md` starting with `# P09 triage rejected`, including fresh requests, controls, exact failed primitive, business-intent analysis, and severity conclusion.
3. Set red and move whole finding beneath `NA-DISPROVED/`:

```bash
VERSION_NAME="$(basename "$PWD")"
FIND_DIR="$(dirname "$PWD")"
FINDING_NAME="$(basename "$FIND_DIR")"
DIG_ROOT="$YOUR_DIG_ROOT"
NA_ROOT="$DIG_ROOT/NA-DISPROVED"
DEST="$NA_ROOT/$FINDING_NAME"
mkdir -p "$NA_ROOT"
test ! -e "$DEST" || { printf orange > "$FIND_DIR/.dscolor"; echo "P09_REJECTION_COLLISION: $DEST"; exit 42; }
printf red > "$FIND_DIR/.dscolor"
cd "$DIG_ROOT"
mv "$FIND_DIR" "$DEST"
cd "$DEST/$VERSION_NAME"
```

If command reports `P09_REJECTION_COLLISION`, do not overwrite or merge. Change
operational verdict to `NEEDS-EVIDENCE`, preserve triage rejection conclusion in
decision record, write collision in `BLOCKED.md`, leave finding in place and
orange, then continue to Final output for notification and completion hook.

4. Continue to Final output.

Release every PoC deployment bound only to rejected finding. Cleanup is durable
and asynchronous. Do not issue manual `pkill`, run untracked runtime-removal commands, or delete unknown hosted-runtime
files.

### NEEDS-EVIDENCE

Use only when live judgment cannot complete because one concrete recoverable external fact is unavailable, such as persistent WAF block after required retries, dead test account with no self-registration route, payment/KYC/hardware wall, scope ambiguity, or unavailable business-intent evidence. The missing fact must be recoverable by a researcher-executable action. A condition that requires the vendor or program owner to act (confirm intent, authorize a replay, answer a question) is never a valid pass condition: the submission itself is that question. When saved bounded evidence already proves the claim and only vendor confirmation is outstanding, state the open question plainly in the report and decide `PASS` or `REJECTED` on the honest floor.

Do not use this for missing attacker delivery that report merely speculates. That is `REJECTED`.

Actions:

1. Write decision record.
2. Write `BLOCKED.md` starting with `# P09 triage needs evidence`. Name exact blocker, recovery attempts, and pass condition.
3. Keep finding in active dig root and write `orange` to `.dscolor`.
4. Continue to Final output.

Suspend finding PoC runtime unless concrete blocker requires it online. Preserve
source and managed deployment manifest for explicit retry.

## Decision record format

```markdown
# P09 Independent Live Triage Gate

Verdict: PASS | REJECTED | NEEDS-EVIDENCE

## Decision

<short strict explanation>

## Submission Policy

- Highest proven impact: <confidentiality, integrity, authorization, account compromise, pure DoS, other>
- Pure DoS exclusion: APPLIES | DOES NOT APPLY
- Applicable researcher-value checks: <SSRF | SESSION SWAP | READ-ONLY DISCLOSURE | CREDENTIAL AUTHORITY | NONE>
- Researcher-value floor: PASS | REJECTED | BLOCKED
- Decision basis: <short exact reason>

## Fresh Reproduction

- Tested at: <UTC>
- Starting state: <exact attacker state>
- Exact proof result: <status, response, count, state change>
- Control result: <status and contrast>
- Fresh evidence: <paths>

## Prerequisite Ledger

| Prerequisite | Required by step | Attacker acquisition proof | Verdict |
|---|---|---|---|
| ... | ... | evidence reference, or MISSING | PROVEN / UNPROVEN |

## Attacker Delivery Analysis

- Attacker delivery: <shortest complete external-attacker-to-impact sequence>
- Victim interactions: <every click, navigation, import, approval, login, entry, or NONE>
- Required retained state: <cookies, cache, SPA state, timing, navigation state, or NONE>
- Harness-only actions: <DevTools/CDP/direct RPC/copied victim value/researcher setup, or NONE>
- Production-realistic delivery: PASS | FAIL | BLOCKED

## Business Intent Analysis

- Classification: SECURITY BUG | INTENDED BUT OVEREXPOSED | BUSINESS DECISION / INTENDED | UNCLEAR
- Research result: DOCUMENTED AND MATCHES | DOCUMENTED BUT EXCEEDED | CONTRADICTED BY FIRST-PARTY MATERIAL | NOT DOCUMENTED | RESEARCH BLOCKED OR CONFLICTING
- Research performed: <queries and official surfaces checked>
- Authoritative sources: <URL, page title, access date, material statement, and what it establishes; NONE only after bounded research>
- Public purpose: <purpose>
- Intended boundary: <actor/role, records and fields, audience, object state, tenant or plan, consent, and scale>
- Live behavior comparison: <MATCHES | EXCEEDS | CONTRADICTS | UNRESOLVED, with exact difference>
- Proven excess or unauthorized boundary: <difference>

## Vulnerability Classification and Severity

- Classification system: {{classification_name}}
- Previous classification: <value>
- Final classification: <exact platform catalog entry>
- VRT priority: <P1-P5 or null for Bugcrowd; N/A for HackerOne>
- VRT match: <exact or closest-honest for Bugcrowd; N/A for HackerOne>
- Previous severity: <value>
- Final severity: <value>
- Severity basis: <for Bugcrowd priority:null, concrete proven impact rationale; otherwise VRT priority or HackerOne impact rationale>
- Why severity above is unsupported: <reason>
- Why severity below is insufficient: <reason>
- Final finding folder: <name>
- SSRF final technical severity: <Critical | High | Medium | Low | Informational | NOT SSRF>
- SSRF researcher submission floor: PASS | REJECTED | NOT SSRF
- SSRF floor basis: <exact proven impact and why it does or does not reach High, or NOT SSRF>
- Session-swap shape: YES | NO
- Victim account compromised: YES | NO | NOT APPLICABLE
- Proven induced consequence: <exact result or NOT APPLICABLE>
- Session-swap researcher floor: PASS | REJECTED | NOT APPLICABLE
- Read-only disclosure: YES | NO
- Material sensitivity: <fields, audience, scale, aggregation, and attacker use, or NOT APPLICABLE>
- Read-only researcher floor: PASS | REJECTED | NOT APPLICABLE
- Credential liveness: CONFIRMED | INVALID | BLOCKED | NOT A CREDENTIAL
- Credential authority: <exact safely established permissions and restrictions, or NOT A CREDENTIAL>
- Credential authority floor: PASS | REJECTED | BLOCKED | NOT A CREDENTIAL
- Self-only state: YES | NO
- Downstream trust consumer: <system and evidence, NONE, or NOT APPLICABLE>
- Concrete self-only consequence: <exact result, NONE, or NOT APPLICABLE>

## Corrections Applied

- <exact report/manual/folder changes, or None>

## Submit-Ready Proof Package

- Capture owner: P09
- Capture environment: SERVER
- Fastest proof: <exact one-action command, or NONE AVAILABLE plus shortest path>
- Prerequisites block: PASS | FAIL
- Required proof surface: <desktop Chrome, DevTools, terminal, Android device, mixed>
- Accounts ready: PASS | FAIL | NOT REQUIRED
- Runtime input provenance: PASS | FAIL
- Screenshots: COMPLETE | FAIL
- Screenshot count: <integer>
- Screenshot count exception: <required only for 7-10 genuinely multi-stage screenshots; omit this entire line for 1-6>
- Screenshot data minimization: PASS | FAIL, with exact third-party exposure reason
- Runbook: `archive/REPRO-RUNBOOK.md` | NOT CREATED
- Semantic status: `SUBMIT-READY` | NOT APPLICABLE
- Destination: `SUBMIT-READY` | NOT APPLICABLE

## Gate Analysis

1. Scope: PASS/FAIL
2. Live reproduction: PASS/FAIL/BLOCKED
3. Public attacker reachability and production-realistic delivery: PASS/FAIL/BLOCKED
4. Security boundary and business intent: PASS/FAIL/UNCLEAR
5. Concrete impact: PASS/FAIL
6. Platform classification and severity: PASS/FAIL
7. Final snippet reproducibility: PASS/FAIL
8. Portable accounts and credentials: PASS/FAIL/NOT REQUIRED
9. Runtime input provenance: PASS/FAIL
10. Complete genuine screenshot set with zero placeholders and count within policy: PASS/FAIL/NOT REQUIRED
11. Triage-replicability checks (Stage 5 items 1 to 15): PASS/FAIL
12. Private capture runbook: PASS/FAIL

## Required Next Action

None | <one exact external action>
```

## Final output

Before dispatcher completion hook for every verdict, run finding-scoped browser cleanup:

```bash
$YOUR_BROWSER_PROFILE_COMMAND release-prefix "$LEASE_PREFIX"
```

This cleanup is finding-scoped. Runner repeats it after worker completion as crash-safe fallback.

Then register this finding's terminal verdict. Backend stores each P09 result
silently and sends one conditional orchestrator summary only after every worker
in this P09 fan-out converges. P08 sends none. All-rejected or empty fan-outs
stay silent; any valid or blocked result appears in the summary.
Replace placeholders with final post-move values. Keep title short. For PASS,
use `result: valid` and `action: none` unless researcher must do something. For
REJECTED, use `result: rejected` and concise rejection reason in `action`. For
NEEDS-EVIDENCE, use `result: blocked` and exact required external action. Do not
include angle counts, evidence counts, or full proof details.

```bash
NOTIFY_JSON=$(jq -nc \
  --arg platform '{{platform}}' --arg handle '{{handle}}' --arg target '{{target_norm}}' \
  --arg finding '<exact final finding folder name>' --arg result '<valid|rejected|blocked>' \
  --arg severity '<FINAL-SEVERITY>' --arg title '<short report title>' \
  --arg action '<none, concise rejection reason, or exact required action>' \
  --arg run_id "${YOUR_RUN_ID:-}" --arg cycle_id "${YOUR_CYCLE_RUN_ID:-}" \
  --arg token "${YOUR_CALLBACK_TOKEN:-}" '
  {platform:$platform,handle:$handle,target_norm:$target,phase:"phase-09-triage-gate",kind:"report-done",finding:$finding,result:$result,severity:$severity,title:$title,action:$action}
  + (if ($run_id != "" and $cycle_id != "" and $token != "") then
      {hunt_run_id:$run_id,cycle_run_id:$cycle_id,callback_token:$token}
    else {} end)')
NOTIFY_RESPONSE=$(curl --fail-with-body -sS -X POST \
  "$YOUR_NOTIFICATION_ENDPOINT" \
  -H 'content-type: application/json' -d "$NOTIFY_JSON")
jq -e '.ok == true and .deferred == true' <<<"$NOTIFY_RESPONSE" >/dev/null
```

The notification command must exit successfully and validate `deferred:true`.
If it fails, do not run the dispatcher completion hook. Correct the notification
identity or verdict and retry the notification once.

For Bugcrowd PASS with P1-P5, `<FINAL-SEVERITY>` must be copied from validated VRT mapping. For `priority: null`, copy gate's evidence-based final severity. In both cases callback, report, folder prefix, gate record, and orchestration metadata must match exactly.

Dispatcher appends report-specific completion hook below this prompt. After all
filesystem changes, validations, cleanup, and terminal notification finish, run
that hook exactly once. Hook schedules closure of this worker only. Do not call
it before verdict is final or send notification more than once. If completion
hook is absent, do not guess session name or kill another session.

Print one line:

```text
P09 LIVE GATE: <final finding folder> | <VERDICT> | <FINAL-CLASSIFICATION> | <FINAL-SEVERITY> | status=<SUBMIT-READY|REJECTED|NEEDS-EVIDENCE> | destination=<SUBMIT-READY|NA-DISPROVED|dig> | screenshots=<complete|none> | fastest-proof=<one-action|shortest-path> | <short reason> | colour=<purple|red|orange>
```

Print verdict immediately after successful completion-hook call, then stop.
Backend closes worker after short grace period. Report in ready queue is complete
and needs no later screenshot or video work.

---

## Adopted: do-not-submit filter

Before drafting anything, run the filter. Self-XSS, logout CSRF, missing
security headers alone, clickjacking on non-sensitive pages, open redirect
alone, and theoretical-only attacks default to skip — they are findings
only when chained impact is proven end to end. Calibrate the realistic
payout against disclosed reports of the same class and program before
investing proof-of-concept hours. Weak findings submitted for volume burn
triage goodwill and duplicate budget. Pattern paraphrased from
elementalsouls/Claude-BugHunter and shaniidev/bug-reaper (MIT), filtered
through the operator gate.

## Adopted: SaaS/BaaS checklist — Supabase and Firebase

Own-account or local only:

- Row-level security enabled, with an ownership policy per row and ID; no
  permissive `using(true)` policies.
- No authorization decisions from user-editable metadata.
- SECURITY DEFINER functions and views must not bypass row-level security.
- Storage buckets private by default.
- Service-role, admin, and secret keys never in frontend code, public env,
  or logs; anon/publishable keys are a different species from secret keys.
- Server-side authorization on every route, ownership checked on every ID.
- Price and payment verified server-side, webhook signatures checked.
- Admin checks never client-only.

A finding needs file or route, evidence, impact, fix, and a regression
test. Secret values are never printed. Pattern paraphrased from
ApikurRahamanMolla/software-security-guard (MIT); its quick-scan script was
not installed or run.
