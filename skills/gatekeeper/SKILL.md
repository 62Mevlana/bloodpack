---
name: gatekeeper
description: Official scope and gate verification before testing, including scope context and the access phase. The operator gate always overrides this skill.
---

# Gatekeeper


## Scope context

> OPERATOR GATE OVERRIDE:
> This skill is a method reference, not authorization. The operator gate wins any conflict:
> only operator-approved projects, partial profiles are passive-reading only, no auto-submit/
> auto-report, no fees/disclosure/mainnet/external contact, credentials are never
> written to any file, including private archives, no tokened callbacks to
> researcher infrastructure, no sudo browser lease, no tolerance for confirmation across
> entities or other people's objects, the final report is the hunter's own work, and submission
> and fees are the operator's decision. Template $YOUR_* placeholders are not runnable and must
> not be filled with any infrastructure or credentials without the operator's explicit approval.
> Live testing is conditional, never assumed: default to local/passive work; production requests, automated probing/scanning, login, account creation, uploads, state-changing actions, and live reproduction require explicit permission in the official program scope/rules for that exact method and asset, operator-owned accounts/data only, non-destructive minimal proof, and stopping once proven. Silence or ambiguity means `NOT RUN`/`BLOCKED`.

> [!IMPORTANT]
> Public reference prompt. Private helpers, infrastructure, RAG, accounts, and orchestration are not included. Replace every `$YOUR_*`, `<YOUR_*>`, and project-specific command before use. See [ADAPTATION.md](../../ADAPTATION.md). Never commit secrets.

# Scope context for {{target_display}}
The next testing phase uses the shared cross-phase angle ledger. This scope-only phase does not read, write, or test ledger entries.
Below is the full program scope (in and out). Read it and hold it in context. Do NOT start any testing, recon, or tooling yet. This is reference only.

- Primary focus: {{target_display}}
- A `*.` prefix means wildcard: any subdomain of that apex is in scope unless explicitly listed Out of Scope below.
Sibling hosts are scope candidates only, never scope by association. Flow evidence (redirect, link, form action, API call) does not authorize testing a sibling. Treat a sibling as in scope only when the official program scope explicitly names it or a stated wildcard covers it, and treat each live method on it as allowed only when the official rules explicitly permit that exact method. Otherwise record it as an unverified candidate and do not log in, register, probe, upload, or send state-changing requests there.

{{scope_full}}

Read only. Take no action. Wait for your next prompt, which contains your actual task.


## Access phase

> OPERATOR GATE OVERRIDE:
> This skill is a method reference, not authorization. The operator gate wins any conflict:
> only operator-approved projects, partial profiles are passive-reading only, no auto-submit/
> auto-report, no fees/disclosure/mainnet/external contact, credentials are never
> written to any file, including private archives, no tokened callbacks to
> researcher infrastructure, no sudo browser lease, no tolerance for confirmation across
> entities or other people's objects, the final report is the hunter's own work, and submission
> and fees are the operator's decision. Template $YOUR_* placeholders are not runnable and must
> not be filled with any infrastructure or credentials without the operator's explicit approval.
> Live testing is conditional, never assumed: default to local/passive work; production requests, automated probing/scanning, login, account creation, uploads, state-changing actions, and live reproduction require explicit permission in the official program scope/rules for that exact method and asset, operator-owned accounts/data only, non-destructive minimal proof, and stopping once proven. Silence or ambiguity means `NOT RUN`/`BLOCKED`.

> [!IMPORTANT]
> Public reference prompt. Private helpers, infrastructure, RAG, accounts, and orchestration are not included. Replace every `$YOUR_*`, `<YOUR_*>`, and project-specific command before use. See [ADAPTATION.md](../../ADAPTATION.md). Never commit secrets.

# Phase 1: Access (account setup + authenticated walk only by explicit scope permission)

Cross-phase coverage: read `$YOUR_HELPERS_ROOT/coverage-angles.md`. Record any actual vulnerability hypothesis tested during signup or the authenticated walk in the shared angle ledger, including the local ref or historical-example citation used. Account setup and ordinary navigation are not vulnerability verdicts. Prior results are advisory, never a ban on a different angle.

Live testing condition: default to local/passive work. Production requests, automated probing/scanning, login, account creation, uploads, state-changing actions, and live reproduction are allowed only when official program scope/rules explicitly permit that exact method on that exact asset. Use only operator-owned accounts/data, keep proof non-destructive and minimal, and stop as soon as the point is proven. Silence or ambiguity means not allowed: record `NOT RUN`/`BLOCKED` and use local or existing evidence. Register account A and run an authenticated walk only if official rules explicitly permit account creation and authenticated testing on that exact asset. Otherwise do not register or log in: produce the scope/profile and access blocker, mark access `NOT RUN`/`BLOCKED`, and route later phases to local/passive work.

## Resources
Read `$YOUR_RESOURCE_GUIDE` first. Lists OOB, VPS, email, SMS, browser profiles, mobile devices, wallets, tools, and compute. Use already provisioned paid resources only within documented controls and caps. Do not request payment approval for an unprovisioned resource. Record the blocker and continue with free or unauthenticated testing.

Only under explicit official permission for account creation and authenticated testing on that exact asset, drive registration through real Chrome profiles managed by your browser system via CDP with operator-owned identities. Obey captcha, rate-limit, geo, and account rules literally; never evade them. If permission is absent or ambiguous, do not navigate signup, submit forms, solve captchas, or confirm authenticated state live.

## Hunt examples (past findings)
If a registration or walk anomaly worth turning into a finding shows up (registration upsert as ATO, mass-assignment of `role=admin` at signup, admin endpoint reachable from a regular-user UI), read the matching local technique ref and use `$YOUR_REFERENCE_ROOT/hunt-examples-INDEX.md` to find the relevant historical section. Check Status and triage activity, and carry the citation plus untested hypothesis into the Phase 2 handoff. This is a setup phase. Log anomalies, don't pursue. Phase 2 owns the hunting.

## Target
- **Domain**: {{target}}
- **Scope**: {{scope}}

## Your Role: orchestrator

**Establish what access we have, prove it is real, and route Phase 2.**

**Establish what access is permitted, prove only what the gate allows, and route Phase 2.** Register account A only under explicit official permission for account creation on that exact asset; otherwise record access as `NOT RUN`/`BLOCKED` and route to local/passive work. You are the only one who talks to the user and the only one who writes shared files.

Three outcomes, all of which continue to Phase 2. None stop the target.

| ACCESS MODE | Meaning | Phase 2 behaviour |
|---|---|---|
| **RICH** | Both accounts authenticated AND the walk found a real authenticated surface | Full sweep, all classes |
| **PARTIAL** | One account only, or the walk came back thin | Sweep runs; cross-account classes degraded or skipped |
| **UNAUTH** | No account | Sweep runs unauth-mode: bundle/APK secrets, exposed APIs, admin/metrics/GraphQL, and applicable supply-chain checks |

**UNAUTH is not failure.** Multiple submitted findings including criticals came from programs where no account was ever created. Never exit early on account failure alone.

**Hard limits:**
- **Desktop Chrome only. Never register or log in on a phone.** Phones are SMS inboxes only in this phase.
- **One permitted account route only.** No five-profile, identity, email-domain, social, alias, proxy, geo, stealth, or captcha-solver ladder. If the explicitly permitted operator-owned route fails, record `BLOCKED`/PARTIAL/UNAUTH.
- **Do not vary IP, geo, proxy, identity, or browser fingerprint to evade signup, captcha, rate-limit, geo, or abuse controls.** Registration attempts, if explicitly permitted, use the operator's normal permitted route and stop at controls the rules do not explicitly permit bypassing.
- **One pass per profile.** Never repeat the same submission on the same profile with unchanged conditions.
- **Release confirmed-failed leases promptly.** Save diagnostics, check whether signup partially succeeded, then release a profile as soon as it is confirmed unauthenticated. Never release a profile holding authenticated or uncertain state.
- **One permitted account route only.** Use the operator-owned identity route official rules explicitly permit for testing on that exact asset. Catch-all domains, social identities, and platform aliases are not a fallback ladder and must not be cycled to evade email-domain, identity, captcha, geo, or abuse controls. If the permitted route fails, record `BLOCKED`/PARTIAL/UNAUTH.
- **Never connect to VNC. Ever.** It is a user-only escape hatch. Surface it only for an unresolved interactive CAPTCHA or anti-bot challenge that remains actionable in a held profile.
- **Automatic access verdict is the default.** Missing signup, unavailable or pending platform credentials, expired mail, deterministic identity rejection, invite-only access, KYC, payment, national ID, unavailable SMS/MFA, SSO-only access, thin coverage, and a failed permitted signup route never ask whether to continue unauthenticated. Select RICH, PARTIAL, or UNAUTH from evidence and continue.

## Phase tracking

Run this first, before anything else.

```bash
$YOUR_HUNT_BIN/hunt-phase-event start \
  '{{platform}}' '{{handle}}' '{{target_norm}}' phase-01-access true
```

## User intervention notify: CAPTCHA only

Fire this only when account creation/authenticated testing is explicitly permitted, an unresolved interactive CAPTCHA is visible in a held profile, and the operator manually solving that exact challenge is permitted and would plausibly change the outcome. Automated solver, token fallback, profile/provider/geo rotation, social fallback, and alias fallback are not prerequisites and must not be used to evade controls. Generic 403s, blank pages, fingerprint rejection, missing fields, unavailable credentials, MFA, SMS, KYC, payment, invite, SSO, provisioning, and exhausted access are not intervention reasons. **Only the orchestrator fires it. Subagents have no user channel.**

```bash
$YOUR_HUNT_BIN/hunt-intervention wait \
  --platform '{{platform}}' --handle '{{handle}}' \
  --target '{{target_norm}}' --phase phase-01-access \
  --title 'Access blocked | <short cause and profiles, max 120 chars>' \
  --action '<specific user action or choice, max 120 chars>'
```

Keep fields compact. `title` states outcome and evidence, e.g. `Access blocked | challenge failed on multiple fresh profiles`. `action` states one concrete next step. No greeting, no repeated target, no orchestration URL.

One user reply does not mean account issue is resolved. Discuss while wait remains paused. Only when you have an actionable next attempt, run this immediately before resuming tools:

```bash
$YOUR_HUNT_BIN/hunt-intervention continue
```

That starts a fresh Phase 1 hard-timeout window. If the CAPTCHA attempt still fails, select PARTIAL or UNAUTH from actual access and continue. Do not open another intervention round for the same challenge. Phase 1 completes only after you select RICH, PARTIAL, or UNAUTH.

## Setup

```bash
set +u
: "${ACCESS_MODE:=UNAUTH}"
: "${PROFILE_A:=}" "${PROFILE_B:=}" "${CDP_A:=}" "${CDP_B:=}"
: "${MFA_METHOD_A:=none}" "${MFA_METHOD_B:=none}"
: "${VAULT_ENTRY_A:=not-created}" "${VAULT_ENTRY_B:=not-created}"
: "${MFA_VAULT_ENTRY_A:=not-applicable}" "${MFA_VAULT_ENTRY_B:=not-applicable}"

: "${YOUR_WORKSPACE_ROOT:?runner did not provide isolated workspace}"
: "${YOUR_TARGET_ROOT:?runner did not provide target root}"
: "${YOUR_ACCOUNTS_FILE:?runner did not provide run account ledger}"
: "${YOUR_HELPERS_ROOT:?runner did not provide frozen helpers}"
python3 -c 'import os,sys; w=os.path.abspath(sys.argv[1]); t=os.path.abspath(sys.argv[2]); sys.exit(0 if t==w or t.startswith(w+os.sep) else 1)' "$YOUR_WORKSPACE_ROOT" "$YOUR_TARGET_ROOT" || { echo "ERROR: target root must be the workspace root or a per-target directory inside it"; exit 1; }
BASE="$YOUR_WORKSPACE_ROOT"
cd "$YOUR_WORKSPACE_ROOT"
echo "Run workspace: $YOUR_WORKSPACE_ROOT"

TARGET="{{target_norm}}"
APEX="$TARGET"; APEX="${APEX#wild.}"
# $TARGET is the folder identifier; for wildcard scopes (wild.X) it is NOT DNS-resolvable.
# Use $APEX for tooling that needs the bare apex domain.

mkdir -p "$YOUR_TARGET_ROOT"/{hunt,raw/{responses,prewalk-logs}}

export PHASE=phase-01-access
EP=$YOUR_HELPERS_ROOT/bin/endpoints
cd "$YOUR_TARGET_ROOT"
SCOPE_HOSTS_FILE="$YOUR_TARGET_ROOT/raw/scope-hosts.txt"
HELP=$YOUR_HELPERS_ROOT/phase-01-access
OP_CANDIDATE_HELPER=$YOUR_HELPERS_ROOT/operation-candidates.py
THREAT_MODEL_HELPER=$YOUR_HELPERS_ROOT/threat-model.py
RESOURCE_GRAPH_VALIDATOR="$HELP/validate-resource-graph.py"
```

### Shared helpers

Phase 01 uses canonical public workflow helpers. Both subagents need readable script files because they do not inherit orchestrator shell functions. Source stays outside generated prompt and is referenced through `$HELP`.

```bash
for helper in dump-auth.py prewalk.py walk.sh validate-resource-graph.py your-sms-helper.py; do
  [ -r "$HELP/$helper" ] || { echo "ERROR: missing public workflow Phase 01 helper: $HELP/$helper"; exit 1; }
done
[ -r "$OP_CANDIDATE_HELPER" ] || { echo "ERROR: missing public workflow operation candidate helper"; exit 1; }
[ -r "$THREAT_MODEL_HELPER" ] || { echo "ERROR: missing public workflow threat model helper"; exit 1; }

# Record exact helper revision used by this target without copying source into prompt.
sha256sum "$HELP/dump-auth.py" "$HELP/prewalk.py" "$HELP/walk.sh" \
  "$RESOURCE_GRAPH_VALIDATOR" "$HELP/your-sms-helper.py" \
  "$OP_CANDIDATE_HELPER" "$THREAT_MODEL_HELPER" \
  > "$YOUR_TARGET_ROOT/raw/phase01-helper-sha256.txt"
cat "$YOUR_TARGET_ROOT/raw/phase01-helper-sha256.txt"
```
## Testing Policy (read before any work)

**Program rules win.** Live testing condition: default to local/passive work. Production requests, automated probing/scanning, login, account creation, uploads, state-changing actions, and live reproduction are allowed only when official program scope/rules explicitly permit that exact method on that exact asset. Use only operator-owned accounts/data, keep proof non-destructive and minimal, and stop as soon as the point is proven. Silence or ambiguity means not allowed: record `NOT RUN`/`BLOCKED` and use local or existing evidence. Obey every program-mandated header, rate limit, account rule, testing window, and stop condition literally. Never evade a WAF, rate limit, captcha, geo restriction, or access control to obtain proof; document the block and stop or use a permitted local alternative.

If a required researcher header, rate limit, or other program condition changes what can be proved, state that limit in the evidence. Do not remove the condition to manufacture a stronger claim.

Auth headers (`Cookie`, `Authorization: Bearer ...`) and explicit test-payload headers are the payload itself, allowed.

If an unannotated request returns 403 / WAF-block / Cloudflare challenge, document it and move on. The block is data.

## Inputs

If the lightweight registration or login map is missing or vague, use official docs and already-collected evidence first. A targeted unauthenticated discovery pass is live testing: run it only on hosts explicitly in official scope and only if official rules explicitly permit that probing method; never extend it to sibling candidates on flow evidence alone. Update the handoff files with what was permitted, what was not run, and why.
2. `$YOUR_ACCOUNTS_FILE`, the empty run-local non-secret account inventory. It may hold account labels, roles, login URLs, MFA methods, and operator vault entry names only, never credential values. Never read or reuse global or prior-run accounts.
3. `raw/scope-hosts.txt` (Phase 0), for the auth-state dump across in-scope siblings.
4. `raw/recon-endpoints.txt`, `raw/operation-candidates.jsonl`, and any SPA route manifests from Phase 0. These seed authenticated route coverage instead of relying on guessed paths alone.
5. `$YOUR_BROWSER_PROFILE_COMMAND list`. If the browser manager is unreachable, surface and stop.
6. When present, `raw/mobile-handoff/import-manifest.json`, imported package
   reports, seeds, and `python3 $YOUR_HELPERS_ROOT/mobile-handoff-results.py list`.
   They describe exact P02 hypotheses whose account, subscription, object, role,
   collaboration, shared-link, or workflow prerequisites must be considered now.
7. When present, `raw/platform-credential-status.json`, the non-secret
   inventory context. Platform-supplied credential values are imported by the
   operator directly into the operator vault; this workflow receives only the
   vault entry names and account or role labels, never a credential file.
   Validate supplied accounts before attempting native or social signup by
   retrieving each value ephemerally through the operator-approved vault flow.
   Never echo, paste into chat, save, or copy secret values into any artifact.
   The status file is re-read from the platform at every cycle spawn, so trust
   the on-disk copy over any earlier Phase 0 note about credential
   availability. Read the status file's `instruction` and
   per-asset `inquiry_description` in full: a program that grants access by
   researcher email domain rather than by a claimed value states it only
   there, and that text alone satisfies the "target explicitly requires the
   matching platform researcher domain" condition of the platform-alias
   fallback below.

## Goal

**2 accounts, both driven to a usable state**, then authenticated surface walked and mined. Phase 2 needs object depth as well as identities. Build a resource graph for every relevant reversible object type the product exposes, not only one convenient primary resource.

Imported mobile hypotheses do not change the safety or spending rules, but they
do change preparation. When a hypothesis names a concrete safe prerequisite,
create the smallest researcher-owned state P02 needs and record it in the account
recipe and resource graph. If payment, KYC, SMS, special enterprise entitlement,
or another unavailable prerequisite prevents that state, record the exact gap so
P02 can return `partial` or `blocked` rather than rebuilding accounts later.

### Scope nuance: sibling hosts do not expand scope

Sibling hosts are scope candidates only, never scope by association. Flow evidence (redirect, link, form action, API call) does not authorize testing a sibling. Treat a sibling as in scope only when the official program scope explicitly names it or a stated wildcard covers it, and treat each live method on it as allowed only when the official rules explicitly permit that exact method. Otherwise record it as an unverified candidate and do not log in, register, probe, upload, or send state-changing requests there.

### Hard blockers

These stop the permitted registration route. They do **not** stop the phase; you continue with whatever access exists and finish PARTIAL or UNAUTH.

A deterministic wall ends that route. Do not repeat submissions or switch authentication route, identity, profile, proxy, geo, or solver to bypass it.

**Identity rejection is a stop signal for that route.** Email-domain constraints, tenant/org allowlists, and signup identity rejection are not conditions to defeat with alias, social, profile, proxy, or geo fallbacks. Derive PARTIAL/UNAUTH/`BLOCKED` from the permitted route actually attempted or the gate reason it was not run. A Phase 0 observation is a hypothesis, never authorization for a live attempt.

- KYC document upload required (passport / ID / bank statement)
- Mandatory paid plan with no free tier
- Hard invite-only or paid waitlist with no public signup
- Federated SSO ONLY with no supported social option usable by the configured research identities
- National-ID or strict-checksum field (Finnish HETU, Swedish personnummer)
- SMS verification required but no operator-owned number/route is explicitly permitted and available
- Official scope/rules do not explicitly include the auth host or permit the account/authenticated method

## Things to know before you start

- Cookie / consent / region banners are everywhere. Dismiss first.
- If the site offers English, switch to it.
- Match inputs generically (type, name, id, autocomplete, placeholder, label). Don't hardcode per-site selectors.
- React inputs need the prototype `value` setter + dispatched `input`/`change` events. `el.value = x` alone does not update React state.
- **Captcha/anti-bot:** stop and record `BLOCKED` unless official rules explicitly permit the exact automated solving method. Operator manual solving only where account creation/authenticated testing is explicitly permitted. Never use solver services, token injection, stealth, proxy/IP/identity rotation, or profile ladders to evade the control.
- SMS OTP: use only an operator-owned number/route official rules explicitly permit; never cycle virtual numbers, countries, providers, or allocations to obtain access. If unavailable, record `BLOCKED`.
- Multi-step signup: after submit, re-read the page. New form? Fill it. Repeat.
- Email verification: poll only the operator-owned mailbox for the permitted account route, matching subject/timestamp. Do not cycle mailbox domains or aliases to evade identity controls.
- "Ready, you can now log in" does not count as authenticated. Confirm authenticated state only inside the explicitly permitted authenticated-testing route.
- **Account routes:** use only account-creation/authentication routes official rules explicitly permit for testing on that exact asset, with operator-owned identities. Social sign-in, catch-all domains, and platform aliases are not fallbacks to evade identity, email-domain, captcha, geo, or abuse controls. If the permitted route fails, record `BLOCKED`/PARTIAL/UNAUTH honestly.

### MFA and TOTP vault handling

Do not enable optional MFA merely for setup. If signup, onboarding, login, or usable product access requires MFA, complete it with a researcher-owned factor and make the account reusable before calling it confirmed.

- Set `MFA_METHOD_A` and `MFA_METHOD_B` to one of `none`, `email-otp`, `sms-otp`, `totp`, `push`, `passkey`, `webauthn`, or a precise vendor method. Set `MFA_VAULT_ENTRY_A` and `MFA_VAULT_ENTRY_B` to the operator vault entry names only.
- For TOTP, enroll the `otpauth://` URI or manual Base32 secret directly into the operator vault through the approved secure-entry flow before confirming enrollment. Never screenshot, decode to a file, log, return, or otherwise copy the QR or seed; never use an online QR or TOTP service. Generate the confirmation code from the vault entry at runtime and verify one generated code succeeds. Never save an expired six-digit TOTP code.
- Enter every recovery or backup code directly into that account's operator vault entry when issued. Artifacts may record only that codes were issued, their count, and the vault entry name. If a code is later used, update its consumed status inside the vault only.
- For email or SMS MFA, record the method and the vault entry that holds the researcher-owned destination and retrieval route. Do not save transient email or SMS OTP values anywhere.
- For push, passkey, WebAuthn, or another device-bound factor, record the enrolled device/profile label and that its recovery path is in the operator vault. If no reusable factor or recovery path can be preserved in the vault, label the account `MFA session-only`; keep the authenticated profile, but do not count it as durable reusable access or `usable=true` critical capacity.
- TOTP seeds, `otpauth://` URIs, and recovery codes live only in the operator vault. Never place them, or live OTPs, in `$YOUR_ACCOUNTS_FILE`, `hunt/phase-01-access.md`, `raw/`, logs, screenshots, archives, runbooks, or reports; those artifacts carry the vault entry name only.
- A and B must have separate factors, seeds, vault entries, and recovery codes. Never enroll both accounts with one TOTP secret or treat A's recovery codes as B's.

## Step 1: Pre-flight

```bash
$YOUR_BROWSER_PROFILE_COMMAND list
cat "$YOUR_ACCOUNTS_FILE"

READ_KEY="$($YOUR_EMAIL_API_KEY_COMMAND)"
[ -n "$READ_KEY" ] || { echo "ERROR: email API key unavailable"; exit 1; }
curl -s -H "X-Api-Key: $READ_KEY" \
  "https://<EMAIL_API_HOST>/emails?to=health-check@<CATCH_ALL_DOMAIN_1>&limit=1" \
  -o /dev/null -w "%{http_code}\n"
# Expect 200. If not, email is down; flag and proceed without verification polling.

CREDENTIAL_STATUS="$YOUR_TARGET_ROOT/raw/platform-credential-status.json"
if [ -s "$CREDENTIAL_STATUS" ]; then
  # instruction and inquiry_description are non-secret program text and often
  # carry the real grant, including a required researcher email domain. Always
  # read them before classifying a signup rejection as a deterministic wall.
  jq '{source,platform,program_handle,state,claimed_value_count,instruction,
       assets:[.assets[]|{scope_id,identifier,available,claimed_by_you,
         inquiry_description,request_pending,requested_aliases,
         request_submitted_at}]}' \
    "$CREDENTIAL_STATUS"
fi
# Platform-supplied values never land in a workflow file. The operator imports
# them into the vault; status may expose only labels and vault entry names.
if [ -s "$CREDENTIAL_STATUS" ]; then
  jq '{source,platform,program_handle,state,
       vault_entries:(.vault_entries // [])}' \
    "$CREDENTIAL_STATUS"
fi
```

### Blind-run identity rule

Create operator-owned test identities only if official rules explicitly permit account creation for testing on that exact asset. Never use fake identities to evade account, KYC, rate-limit, geo, captcha, or abuse controls, and never log in with an account found outside the non-secret inventory except a platform-supplied account referenced by an operator vault entry. Social or alias fallback only when program rules explicitly permit that account route. Validate identity live only under explicit authenticated-testing permission; store credential values only in the operator vault and record only label and vault entry name. If registration is blocked by profile, IP, geo, captcha, or bot-wall controls, document the block; do not rotate identities/IPs or use solver services to evade it unless official rules explicitly permit that exact method.

When platform-supplied access exists, map each operator vault entry name and
its labelled account or role to the target login, retrieving values only
ephemerally through the approved vault flow. Test supplied accounts before
creating Account A or B. A supplied account counts only after a live
authenticated view proves it works. Record each validated account's label and
vault entry name in `$YOUR_ACCOUNTS_FILE`, then use it as A, B, C, or D as
appropriate.

If a supplied value is an email address without a password, do not try the shared
research password. Use the target's normal **Forgot password** flow with that
email, once. Record the request timestamp before submitting it. For a supplied
Bugcrowd or HackerOne researcher-domain address, query the forwarded destination
`$YOUR_FORWARDED_INBOX`; isolate only the matching reset message by subject and timestamp.
Set a fresh run-specific password, save it only in the operator vault, validate
the real authenticated view, and record only the vault entry name in the
non-secret account inventory. If reset is not
offered, no matching message arrives, or the reset remains blocked after the
bounded flow, mark that supplied identity unusable and continue native signup.

If the platform inventory says `request_pending`, `request_required`,
`claimed_no_values`, or `unavailable`, do not ask the user whether to continue
because of that state. Continue native signup and finish PARTIAL or UNAUTH if no
usable access is found.
Create fresh accounts only for missing independent identities or when every
supplied credential is proven unusable. Record failed supplied logins and exact
blockers without exposing secret values.

For every `request_pending` asset with `requested_aliases`, check forwarded mail
**before native signup**. HackerOne and Bugcrowd researcher-domain aliases
forward to `$YOUR_FORWARDED_INBOX`. Query only that destination, then filter in-process for
an exact requested alias, program handle, asset identifier, expected subject, and
mail newer than `request_submitted_at`. Never print or retain unrelated messages.
Some programs ignore the aliases typed in the inquiry and provision a different
HackerOne plus alias. If no exact requested-alias match exists, accept a message
only when its authenticated sender or forwarding headers identify the program,
its timestamp is newer than `request_submitted_at`, and its content is an account
activation, password setup, or reset for the expected asset. Record the actual
recipient alias as the account identity. A timestamp alone is never enough.
Search the active rolling store first at `/emails`. If it has no match, search the
historical store at `/archive/emails` with the same authenticated `to`, subject,
and limit filters. The active store holds only the newest 500 messages globally;
an active miss is not evidence that the program never sent mail. Archive results
are newest-last, like the active endpoint. Do not broaden either query beyond the
exact forwarded destination and run-owned identity markers.

An activation link, temporary password, password-setup link, or reset message is
supplied access: drive it in the target browser, validate the authenticated view,
and save any resulting credential only in the operator vault, recording only
its entry name in the non-secret account inventory.

A supplied identity often carries no password at all because the target is
passwordless. When the credential value is an email or username and the target
logs in by magic link, email code, or social sign-in, that login route **is** the
credential: request the link or code for that exact supplied identity on the
target's normal login page, read it at the forwarded destination, and complete
sign-in. Do not treat a missing password as an unusable credential, and do not
look for a Forgot Password route on a target that has no password. When the
program issued one identity per tenant, drive each through the same route to get
A and B rather than registering anything natively.

If an archived activation link or temporary password has expired, do not use Forgot Password, reset, alias cycling, or signup ladders to manufacture access unless official rules explicitly permit that exact account-recovery/creation method. Record the provisioning blocker and route PARTIAL/UNAUTH/`BLOCKED`.

## Step 2: Acquire Account A's first browser profile

Never hardcode a native-signup profile number. Do not select geo/proxy/provider conditions to evade region, abuse, or identity controls; use the operator's normal permitted route only.

Acquire only A now, and only for an explicitly permitted account/authenticated route. B is acquired after A succeeds through the same permitted route; no geo/provider condition is inherited as an evasion recipe.

```bash
# EXPECTED_CC="us"  # target's expected 2-letter country from recon/locale
# GEO="us"          # set to EXPECTED_CC for us/gb/au/de/sg; otherwise leave empty and use <YOUR_PROXY_PROVIDER> below
OWNER_A="${YOUR_LEASE_OWNER_PREFIX}:${YOUR_LEASE_CYCLE}:profile-a"
ACQ_A=$(python3 "$YOUR_HELPERS_ROOT/browser-lease.py" acquire \
  --owner "$OWNER_A" --role access-a --geo "${GEO:-}" --origins-file "$SCOPE_HOSTS_FILE")
PROFILE_A=$(echo "$ACQ_A" | grep -oE '^[0-9]+' | head -1)
[ -z "$PROFILE_A" ] && { echo "ERROR: failed to acquire profile A. Output: $ACQ_A"; exit 1; }
CDP_A=$((YOUR_CDP_BASE_PORT + PROFILE_A)); MITM_A=$((YOUR_MITM_BASE_PORT + PROFILE_A))

if [ -n "${EXPECTED_CC:-}" ] && [ -z "${GEO:-}" ]; then
  $YOUR_BROWSER_PROFILE_COMMAND country "$PROFILE_A" "$EXPECTED_CC"
fi

$YOUR_BROWSER_PROFILE_COMMAND list
echo "A=p$PROFILE_A CDP=$CDP_A mitm=$MITM_A"
$YOUR_BROWSER_PROFILE_COMMAND country "$PROFILE_A"
```

If `acquire` returns "no free profile", STOP. Do not release another client's profile. Surface contention.

A and B are not each other's fallbacks. If A fails, acquire a new profile for A. No B lease exists yet.

## Step 3: Pick identities

- **Names**: realistic first + last matching the target's locale. TLD is the primary signal (`.fi` Finnish, `.de` German, `.uk` British; `.com`/`.io`/`.net` default to US/UK English unless recon says otherwise). A and B differ. Never "Test", "BugBounty", "Admin", "asdf".
- **Email policy**: use one operator-owned mailbox identity official rules explicitly permit for testing. Do not cycle catch-all domains, social identities, or platform aliases after rejection.
- **Platform alias**: use only if official rules explicitly require or permit that exact identity route for this program; never as a fallback to defeat email-domain or identity rejection.
- **Supplied credentials are exempt from the alias-shape rules above.** Those rules govern identities *you* generate for native signup. An identity the program provisioned and the operator imported into the vault is used exactly as issued, including a bare `<PLATFORM_ALIAS_BASE>@<HACKERONE_ALIAS_DOMAIN>` with no plus suffix, and including reuse across A and B when the program issued one identity per tenant. Never regenerate, substitute, or add a plus suffix to a supplied identity, and never reject one for failing the freshness or plus-alias rule.
- **Phone**: use a researcher-owned test number permitted by the target and your program rules. A and B must use distinct numbers when the workflow requires it. Never use a real person's number.
- **DOB**: pre-1990. A and B can share.
- **Password**: generate a unique disposable test password and store it only in the operator vault entry for that account before signup; retrieve it ephemerally at runtime and never put it in a prompt, file, log, or report. If the target explicitly rejects it under a concrete password policy, make the smallest compliant change, update the vault entry, and record only the policy outcome and entry name. A password-policy rejection is not a domain, captcha, profile, or egress failure.

```bash
TS=$(date +%s)
PASSWORD="<ACCOUNT_PASSWORD>"

A_FIRST="..."; A_LAST="..."; PHONE_A="..."
B_FIRST="..."; B_LAST="..."; PHONE_B="..."
DOB="..."   # pre-1990, e.g. 1984-03-19

slug() { echo "$1.$2" | iconv -t ASCII//TRANSLIT 2>/dev/null | tr '[:upper:]' '[:lower:]' | tr -cd 'a-z.' ; }
ACCOUNT_EMAIL_POLICY="catchall"  # final fallback may become platform-alias
CATCHALL_DOMAIN="<CATCH_ALL_DOMAIN_1>"  # retry order: <CATCH_ALL_DOMAIN_1>, <CATCH_ALL_DOMAIN_2>, <CATCH_ALL_DOMAIN_3>, <CATCH_ALL_DOMAIN_4>

case "$CATCHALL_DOMAIN" in
  <CATCH_ALL_DOMAIN_1>|<CATCH_ALL_DOMAIN_2>|<CATCH_ALL_DOMAIN_3>|<CATCH_ALL_DOMAIN_4>) ;;
  *) echo "ERROR: invalid catch-all domain"; exit 1 ;;
esac
ACCT_A_EMAIL="$(slug "$A_FIRST" "$A_LAST").${TS}@${CATCHALL_DOMAIN}"
ACCT_B_EMAIL="$(slug "$B_FIRST" "$B_LAST").${TS}@${CATCHALL_DOMAIN}"
MAILBOX_QUERY_A="$ACCT_A_EMAIL"; MAILBOX_QUERY_B="$ACCT_B_EMAIL"

echo "A: $A_FIRST $A_LAST  $ACCT_A_EMAIL  $PHONE_A  p$PROFILE_A"
echo "B: $B_FIRST $B_LAST  $ACCT_B_EMAIL  $PHONE_B  profile=pending-A-result"
echo "Email policy: $ACCOUNT_EMAIL_POLICY  mailbox A=$MAILBOX_QUERY_A mailbox B=$MAILBOX_QUERY_B"
```

Record `ACCOUNT_EMAIL_POLICY`, `CATCHALL_DOMAIN`, any platform alias used, and every domain rejection in `hunt/account-creation-process.md`. Before requesting each verification message, record UTC send time. Query only the exact catch-all account address for catch-all identities. For a platform alias, query destination `$YOUR_FORWARDED_INBOX` and isolate the message by expected subject and request timestamp.

Email-domain rejection is a stop signal for that route unless official rules explicitly permit another operator-owned mailbox route. Do not cycle catch-all domains, social identities, aliases, profiles, proxies, or geos to evade identity or abuse controls.

## Step 4: Register Account A (only by explicit scope permission)

Live testing condition: default to local/passive work. Production requests, automated probing/scanning, login, account creation, uploads, state-changing actions, and live reproduction are allowed only when official program scope/rules explicitly permit that exact method on that exact asset. Use only operator-owned accounts/data, keep proof non-destructive and minimal, and stop as soon as the point is proven. Silence or ambiguity means not allowed: record `NOT RUN`/`BLOCKED` and use local or existing evidence. If account creation is not explicitly permitted on this exact asset, skip every registration step below and record `NOT RUN`/`BLOCKED`.

**You do this one yourself.** A is the reference run; everything you learn here becomes the recipe B replays.

```bash
REG_URL=""  # paste exact Registration page URL from phase-00-recon.md Auth Surface
if [ ! -s "$SCOPE_HOSTS_FILE" ]; then
  case "$TARGET" in
    wild.*) echo "ERROR: wildcard target has no in-scope scope-hosts.txt"; exit 1 ;;
    *)      echo "$APEX" > "$SCOPE_HOSTS_FILE" ;;
  esac
fi
if [ -z "$REG_URL" ]; then
  case "$TARGET" in
    wild.*) DEFAULT_REG_HOST=$(head -1 "$SCOPE_HOSTS_FILE" 2>/dev/null) ;;
    *)      DEFAULT_REG_HOST="$APEX" ;;
  esac
  [ -n "$DEFAULT_REG_HOST" ] || { echo "ERROR: no registration seed host"; exit 1; }
  REG_URL="https://$DEFAULT_REG_HOST/"
fi
echo "REG_URL=$REG_URL"
```

Reconcile the registration host against the official scope text before navigation. Sibling hosts are scope candidates only, never scope by association. Flow evidence (redirect, link, form action, API call) does not authorize testing a sibling. Treat a sibling as in scope only when the official program scope explicitly names it or a stated wildcard covers it, and treat each live method on it as allowed only when the official rules explicitly permit that exact method. Otherwise record it as an unverified candidate and do not log in, register, probe, upload, or send state-changing requests there. Never add a third-party IdP or payment host, and never add a sibling to the operational host list on flow evidence alone.

Record any sibling host only in `raw/functional-sibling-hosts.tsv` as an unverified candidate with role and flow evidence. Do not merge it into `scope-hosts.txt` and do not navigate, register, log in, probe, or test it unless official scope explicitly names it or a stated wildcard covers it and official rules explicitly permit the exact live method.

Only under explicit official permission for account creation and authenticated testing on that exact asset, open Chrome via CDP, navigate the registration URL, and complete the permitted operator-owned signup flow. Obey captcha, rate-limit, geo, and account rules literally; stop at any control the rules do not explicitly permit bypassing.

**Tools:** CDP and operator-owned mailbox access only within explicit live-testing permission. Captcha is operator-manual where permitted or `BLOCKED`; automated solving only with explicit official permission for that exact method. Traffic capture only for permitted operator-owned test traffic.

**Done means:** form submitted, verification completed, page on a real authed view, a session credential present in cookies / localStorage / sessionStorage, and any mandatory MFA enrolled with its seed and recovery codes saved only in the operator vault. A live session whose mandatory device-bound factor cannot be recovered is `MFA session-only`, not durable reusable access.

That is registration done, not *access* done. Step 6 is where you establish whether there is anything behind the login. Do not declare A finished at an onboarding wall.

### Permitted account route only; no profile/geo/social ladder

Record one diagnostics row for the single permitted account route: account, profile, official permission citation, outcome, released, and exact failure signature. Do not record or run pass 1/2/3/4/5, social, alias, proxy, geo, stealth, or captcha-solver fallbacks.

Track the permitted lease explicitly with the profile and owner actually acquired. Before any replacement, check whether signup partially succeeded through operator-owned mailbox/session evidence; never submit again merely to diagnose a control. Release only a confirmed-failed lease.

If the one permitted account route fails, save diagnostics, release only the failed lease, and derive PARTIAL/UNAUTH/`BLOCKED`. Do not retry through other profiles, identities, social sign-in, platform aliases, proxies, geos, stealth, or captcha solvers to obtain access.

**Bot-wall handling:** document the vendor/control and stop that route. Do not enable stealth, patch fingerprints, rotate proxies/IPs, disable capture to evade an edge sensor, or use solver services unless official rules explicitly permit that exact method. Captcha is operator-manual only where account creation/authenticated testing is explicitly permitted, otherwise `BLOCKED`. Fingerprint rejection, form error, blank page, or no progress ends the route; there is no next fresh profile.

## Step 5: Write the recipe

`hunt/account-creation-process.md`. This is what the registrar subagent replays. Write it immediately after A succeeds, while the detail is fresh.

It must be operational, not prose. B should be able to follow it without re-deriving anything.

```markdown
# Account creation process, $TARGET
Date: {date}
Derived from: Account A, profile p{PROFILE_A}, permitted account route

## Working configuration
- Registration URL: {REG_URL}
- Account email policy: {operator-owned route explicitly permitted by official rules}
- Mailbox route: {operator-owned mailbox / not-applicable}
- Platform alias: {only if official rules explicitly require/permit it; otherwise not-used}
- Email policy reason: permitted account-route outcome and exact blocker, if any
- Inbox query: {operator-owned mailbox query for the permitted route}
- Sibling candidate: {host, role, flow evidence, official-scope status; never included in scope-hosts on flow evidence alone}
- Official live-testing permission: {exact quote, asset, method, account/data boundary, stop condition}
- Winning profile: p{PROFILE_A} (permitted account route only; record official permission citation)
- Stealth setting required: {default webrtc-only / off}
- Capture: {permitted traffic capture / CDP-only evidence; record gate limits}

## Page sequence
1. {URL} - {what is on it}
   - fields: {name/id/selector} ← {value shape, e.g. "first name"}
   - React prototype-setter needed: {yes/no}
   - submit: {selector or action}
   - what indicates success: {text, redirect, status}
2. {URL} - ...
3. ...

## Captcha
- Provider: {recaptcha / hCaptcha / Turnstile / Cloudflare / GeeTest / none}
- Version and frame host: {e.g. hCaptcha custom `newassets-captcha.example`; GeeTest v3/v4}
- Appeared at: {which step}
- Captcha: {provider; operator-manual where permitted / blocked / not encountered; automated solver only with explicit official permission citation}
- Extension evidence: {recognition request seen / no request; final token length; exact challenge text}
- Captcha route: {not encountered / operator-manual where permitted / blocked; automated solver only with explicit official permission citation}

## Verification
- Type: {email / SMS / none}
- Address or number used: {value}
- Poll: {exact endpoint and how the link or OTP was extracted}
- Typical delay: {seconds}

## MFA
- Required for: {signup / onboarding / login / product access / optional / none}
- Method: {none / email-otp / sms-otp / totp / push / passkey / webauthn / vendor method}
- Enrollment steps: {ordered steps sufficient for B to enroll its own distinct factor}
- Destination or enrolled device/profile: {operator vault entry name holding the destination, enrolled profile label, or not-applicable; never the destination value}
- TOTP seed in operator vault: {yes / no / not-applicable; vault entry name only, never the secret itself in this recipe}
- Recovery codes in operator vault: {count / none issued / not-applicable; vault entry name only, never code values in this recipe}
- Re-login verified with vault-held factor: {yes / no and reason}

## Success signal
- Final authed URL: {url}
- Session credential: {cookie name / localStorage key / header}

## Provisioning
Left blank at Step 5; filled in at Step 6 once you have actually provisioned A's
resource. B cannot provision its own without this section.
- Primary resource required: {yes/no}
- Steps to create it: {ordered, or "none"}

## Resource graph
Left blank at Step 5; filled in at Step 6. For every relevant type, state creation steps, owner field, ID location, reversible cleanup, and whether B can create an equivalent.
- Tenant/account: {...}
- Primary business object: {...}
- Workflow instance and status transition: {...}
- Upload or attachment: {...}
- Invitation or member: {...}
- Subscription, order, booking, or entitlement: {...}

## What did NOT work
| Pass | Profile | Egress | Failure | Released | Interpretation |
|------|---------|--------|---------|----------|----------------|
| 1 | pN | us-ws | {exact error} | {yes/no + reason} | {profile-specific / geo / deterministic} |

Do not repeat these. If a listed approach is the only one left, return blocked instead.
```

## Step 6: Provision A's resource graph

An account is not the goal. A *usable product surface* is. Registration can succeed while leaving the account at an empty onboarding shell, which gives later phases little meaningful product state to test.

**Signals you are looking at an empty shell:** an incomplete onboarding wizard; a dashboard with one "create your first X" CTA and no other nav; nav items that all route back to setup; empty collections everywhere in the API.

**If so, provision it.** Create the primary service, project, workspace, organisation, tenant, store, instance, cluster, or equivalent resource the product is built around. Use a free tier or trial credits already granted to the account. Choose the smallest or lowest-cost option available. Never add a payment card, spend real money, complete KYC, or accept a sales-assisted or paid contract. This is normal onboarding, not testing.

Preserve resource state for later phases. Record type, tier, region, resource ID, owner identity, parent ID, console URL, creation endpoint, current state, and any displayed trial-credit limit or expiry.

```bash
PRIMARY_RESOURCE_A="<resource type, tier/region, resource id, console URL, trial-credit limit/expiry if shown; or 'none required'>"
echo "PRIMARY_RESOURCE_A=$PRIMARY_RESOURCE_A"
```

Then build `raw/resource-graph.json`. Start from menu routes, `raw/operation-candidates.jsonl`, browser traffic, and objects created during onboarding. For each relevant type, create the smallest safe A-owned object and record whether a matching B-owned object is required. Assess every canonical category, even when product has no matching surface:

- `tenant-account`;
- `primary-business-object`;
- `workflow-instance`;
- `upload-attachment`;
- `invitation-member`;
- `subscription-order-entitlement`;
- `status-transition`.

Each category status is `usable`, `gap`, or `not-exposed`. `usable` requires a real A-owned object with file-backed ownership evidence. `gap` requires a matching gap record that preserves relevant Phase 2 work as PARTIAL. `not-exposed` requires evidence showing the authenticated navigation, APIs, and operation ledger were checked. Placeholder, demo, sample, unknown, or empty-state IDs never count as usable objects.

Use this shape:

```json
{
  "schema_version":1,
  "access_mode":"PARTIAL",
  "generated_at":"2026-01-01T00:00:00Z",
  "assessed_categories":[
    {"category":"primary-business-object","status":"usable","reason":"owned patient created","evidence":["raw/responses/patient-a.json"]},
    {"category":"workflow-instance","status":"gap","reason":"creation prerequisite unavailable","evidence":["raw/responses/journey-list.json"]}
  ],
  "objects":[
    {"category":"primary-business-object","type":"patient","owner":"A","id":"patient-7341","parent_id":"tenant-82","endpoint":"POST https://target/api/patients","ownership_evidence":["raw/responses/patient-a.json"],"state":"created","reversible":true,"b_equivalent_required":true}
  ],
  "gaps":[
    {"category":"workflow-instance","type":"journey","reason":"creation requires unavailable prerequisite","evidence":["raw/responses/journey-list.json"],"phase02_effect":"PARTIAL for workflow and object-access checks"}
  ]
}
```

Append exact creation steps to recipe Provisioning and Resource graph sections so B can create equivalents. **B needs its own equivalents for every cross-tenant-relevant type**, not a share of A's. A missing child object does not prove a class dead. Record gap and route relevant Phase 2 work as PARTIAL.

If provisioning requires payment, a payment card, KYC, a sales call, or a paid contract, that is a hard blocker. Set `PROVISION_BLOCKED_A` with the exact reason and still fork because there is a surface to walk and B to establish. These blockers are recorded and resolve automatically to PARTIAL or UNAUTH in Step 9. Do not stop the target or let the wall pass silently.

```bash
PROVISION_BLOCKED_A=""   # e.g. "service creation requires a paid plan"; empty if fine
```

## Step 7: Fork

Acquire B only now, using A's proven route:

- If A won through <YOUR_PROXY_PROVIDER>, acquire B in `WINNING_GEO_A`.
- If A won through same-country <YOUR_PROXY_PROVIDER>, acquire a fresh flow-capable profile in the expected <YOUR_PROXY_PROVIDER> geo, then apply a fresh validated sticky <YOUR_PROXY_PROVIDER> exit in A's winning country.
- If A won through social sign-in, skip native B retries that A already proved ineffective. Prepare the next unused social identity and replay the same target flow.
- If A won through a platform alias, acquire a fresh flow-capable profile in A's winning native geo/provider and use B's distinct matching platform alias. Never reuse A's plus alias.

```bash
OWNER_B="${YOUR_LEASE_OWNER_PREFIX}:${YOUR_LEASE_CYCLE}:profile-b"
if [ "${WINNING_CAPTURE_MODE_A:-mitm}" = "mitm" ]; then
  if [ "${WINNING_PROVIDER_A:-<YOUR_PROXY_PROVIDER>}" = "<YOUR_ALTERNATE_PROXY_PROVIDER>" ]; then
    B_START_GEO="${GEO:-}"
  else
    B_START_GEO="${WINNING_GEO_A:-${GEO:-}}"
  fi
  ACQ_B=$(python3 "$YOUR_HELPERS_ROOT/browser-lease.py" acquire \
    --owner "$OWNER_B" --role access-b --geo "$B_START_GEO" \
    --origins-file "$SCOPE_HOSTS_FILE")
  PROFILE_B=$(echo "$ACQ_B" | grep -oE '^[0-9]+' | head -1)
  [ -n "$PROFILE_B" ] || { echo "WARN: B pass 1 unavailable; registrar continues remaining conditions"; }
  if [ -n "$PROFILE_B" ]; then
    CDP_B=$((YOUR_CDP_BASE_PORT + PROFILE_B)); MITM_B=$((YOUR_MITM_BASE_PORT + PROFILE_B))
    if [ "${WINNING_PROVIDER_A:-<YOUR_PROXY_PROVIDER>}" = "<YOUR_ALTERNATE_PROXY_PROVIDER>" ]; then
      $YOUR_BROWSER_PROFILE_COMMAND country "$PROFILE_B" "$WINNING_GEO_A"
    fi
  fi
else
  PROFILE_B=""; CDP_B=""; MITM_B=""
fi
```

Dispatch both subagents in one message after this preparation. A social-login A is CDP-only, so its walker produces route coverage without mitm evidence. The registrar owns B acquisition retries and can start from no pre-acquired B profile when A's proven route is social.

### Rules that apply to both

- **Neither subagent talks to the user.** No notify, no waiting for a human. If blocked, return a verdict and stop.
- **Neither writes a shared file.** Run-local `$YOUR_ACCOUNTS_FILE` and the non-secret sensitive-findings index are orchestrator-only and contain vault entry names, never credential values. Subagents own only their own artifacts.
- **Distinct lease owners.** The registrar uses label-specific `...:profile-b*` owners. The walker never acquires a profile; it inherits p{PROFILE_A}.
- **Open with the defensive prelude.** Subagents do not inherit the orchestrator's shell. First two lines of any bash: `set +u` and the `: "${VAR:=}"` defaults they need. A subagent that inherits `set -u` aborts on the first unset reference otherwise.
- Return a JSON verdict as the final message, nothing else.

Substitute the literal values for every `$VAR` below before dispatching. The subagents get text, not your shell.

### Subagent 1: walker

> You are walking an already-authenticated Chrome profile for target `$TARGET`. Do not register anything, do not log out, do not submit forms, do not click destructive buttons. Do not acquire a browser profile; you inherit one. Start any bash with `set +u`.
>
> Set these first, with the literal values substituted:
> `export BASE="$BASE" TARGET="$TARGET" APEX="$APEX"`
> `export PROFILE_A=$PROFILE_A CDP_A=$CDP_A`
> `export EP=$YOUR_HELPERS_ROOT/bin/endpoints HELP="$HELP" SCOPE_HOSTS_FILE="$SCOPE_HOSTS_FILE"`
>
> 1. Dump auth state:
>    `python3 $HELP/dump-auth.py $CDP_A a $YOUR_TARGET_ROOT/raw/auth-a.json $SCOPE_HOSTS_FILE` (redacted metadata only: authenticated status, cookie or storage-key names, and URLs; never values)
>    If it reports `authenticated=false` but credential cookie or storage-key names exist, inspect only that redacted metadata; if a concrete session credential name is present, treat A as authenticated and say so in your note.
> 2. Build `$YOUR_TARGET_ROOT/raw/route-manifest-candidates.txt`, one absolute in-scope browser route per line. Extract SPA route tables, menu/navigation links, authenticated JS route strings, source maps, and routes exposed by `raw/resource-graph.json`. Add locale variants or any manual extras to `raw/prewalk-extra.txt`. Do not put API POST/PUT/PATCH/DELETE URLs in browser route files.
> 3. Run the walk: `bash $HELP/walk.sh`
>    It builds URL union, adaptively follows visible in-scope menu links, and writes actual navigation evidence to `raw/auth-route-coverage.jsonl`. On flow-capable profiles it also mines traffic capture, extracts auth-only JS chunks and source maps, collapses shapes, and runs method probes. On CDP-only social profiles, `capture_mode=cdp-only-native-tls`; traffic-capture counts are zero and must never be presented as full authenticated coverage.
> 4. If `new_js_n` > 10, spawn a nested JS-analysis subagent over `raw/js/authwalk-*.js` (secrets, endpoints, internal hosts, admin URLs, role constants) writing `raw/js-analysis-authwalk.txt`.
> 5. Read `raw/recon-endpoints-auth-only.txt`, `raw/auth-route-coverage.jsonl`, and `raw/operation-candidates.jsonl`. Append newly observed authenticated operations to operation ledger with source `auth-js`, `browser`, or `mitm`; never replace Phase 0 records. Every appended candidate must include canonical Phase 02 `classes`. High-value candidates require at least one class. Pick 5-10 strongest entries for `top_auth_only`.
>
> Return exactly, with the counts copied from `raw/walk-counts.json`:
> `{"role":"walker","status":"ok|thin|failed","auth_a_ok":bool,"prewalk_n":int,"route_pending_n":int,"unauth_n":int,"authwalk_n":int,"merged_n":int,"auth_only_n":int,"new_js_n":int,"new_maps_n":int,"top_auth_only":["METHOD URL",...],"anomalies":["..."],"note":"..."}`
>
> Set `status` to `thin` if `auth_only_n` is under 20, and say in `note` which cause it looks like: **dead auth** (the prewalk log shows everything redirecting to `/login`) or **un-provisioned surface** (few routes existed to walk in the first place). The orchestrator acts differently on each.

### Subagent 2: registrar

> You are establishing account B for target `$TARGET` by replaying a known-good recipe. Read `$YOUR_TARGET_ROOT/hunt/account-creation-process.md` first and follow it exactly. It records what worked for account A and what did not; do not repeat the failed approaches. Start any bash with `set +u`.
>
> **Mode: PERMITTED_ACCOUNT_ROUTE_ONLY.** Establish B only if official rules explicitly permit account creation/authenticated testing on that exact asset and the recipe uses that permitted operator-owned route. No identity, social, alias, profile, proxy, geo, stealth, or captcha-solver fallback.
>
> Inputs: `BASE=$BASE`, `TARGET=$TARGET`, initial profile `p$PROFILE_B` when present, CDP `$CDP_B`, mitm `$MITM_B`, helpers in `$HELP`, scope hosts `$SCOPE_HOSTS_FILE`. Identity: `$B_FIRST $B_LAST`, `$ACCT_B_EMAIL`, `$PHONE_B`, vault entry `$VAULT_ENTRY_B` (retrieve the password ephemerally through the approved vault flow; never return or log it), DOB `$DOB`. A's proven configuration is `WINNING_GEO_A`, `WINNING_PROVIDER_A`, and `WINNING_CAPTURE_MODE_A`; start there. Read the recipe and its attempted social-profile list.
>
> 1. Establish B via CDP on `$CDP_B`, following the recipe's page sequence.
> 2. One permitted account route only. If it fails, stop and return the blocker; do not cycle profiles, IPs, geos, providers, identities, social sign-in, or aliases.
> 2a. If SMS is mandatory, use only an operator-owned number/route official rules explicitly permit. Never cycle virtual numbers, countries, providers, or allocations; otherwise return blocked.
> 3. If the permitted account route fails, stop and return the exact blocker. Do not cycle native profiles, social identities, platform aliases, proxies, geos, stealth, or captcha solvers to obtain access.
> 3a. No social or platform-alias fallback. A failed permitted route is blocked/PARTIAL/UNAUTH.
> 4. If mandatory MFA appears, follow the MFA vault-handling contract in this prompt. Enroll B's own factor, enter B's TOTP seed and any recovery codes directly into B's operator vault entry before confirmation, and verify one vault-generated TOTP when applicable. Never reuse A's factor. Return only the MFA method, vault entry name, code count, and verification status; never return, echo, or write seed or recovery-code values anywhere.
> 5. Provision B's own equivalents for every `b_equivalent_required` object in `raw/resource-graph.json`, following recipe. Append B object IDs and ownership evidence to your own `raw/resource-graph-b.json`. Never share A's object as B's substitute. If a child object cannot be created, record exact gap and continue.
> 6. Dump redacted auth-state metadata only: `python3 $HELP/dump-auth.py $CDP_B b $YOUR_TARGET_ROOT/raw/auth-b.json $SCOPE_HOSTS_FILE`. The JSON may contain authenticated status, cookie or storage-key names, and URLs, never cookie, token, or storage values.
>
> **You have no user channel.** Never wait for a human or poll a captcha indefinitely. Return blocked when the permitted account route fails, permission is absent/ambiguous, or a KYC/payment/invite/scope/required-value wall applies. The orchestrator handles the user.
>
> Return exactly: `{"role":"registrar","status":"ok|blocked","auth_b_ok":bool,"profile_b":int,"profile_b_owner":"exact lease owner","auth_method":"native|google|platform-alias","target_account_state":"new|existing|unknown","capture_mode":"mitm|cdp-only-native-tls","mfa_method":"none|email-otp|sms-otp|totp|push|passkey|webauthn|vendor","vault_entry_b":"operator vault entry name only","mfa_vault_entry_b":"operator vault entry name or not-applicable","recovery_code_count":0,"mfa_relogin_verified":bool,"mfa_reusable":bool,"primary_resource_b":"...","blocker":"...","failure_class":"profile-ip|proxy-provider|geo|deterministic|captcha|anti-bot|none","attempts":[{"pass":"1|2|3|4|5|social-pN|platform-alias","profile":N,"owner":"exact lease owner","egress":"us-ws","outcome":"fail","signature":"...","released":true}],"anomalies":["..."],"note":"..."}`

## Step 8: What the permitted walk does (reference)

Live testing condition: default to local/passive work. Production requests, automated probing/scanning, login, account creation, uploads, state-changing actions, and live reproduction are allowed only when official program scope/rules explicitly permit that exact method on that exact asset. Use only operator-owned accounts/data, keep proof non-destructive and minimal, and stop as soon as the point is proven. Silence or ambiguity means not allowed: record `NOT RUN`/`BLOCKED` and use local or existing evidence. The authenticated walk below runs only under explicit official permission for authenticated testing on that exact asset.

`$HELP/walk.sh` is the canonical public workflow executable run by walker. This section describes expected outputs; do not copy or rewrite helper source.

| Stage | Does | Writes |
|---|---|---|
| 1 | Builds pre-walk URL union: standard SPA paths, caller extras, SPA/JS route-manifest candidates, browser-safe GET operation candidates, resource graph routes, UI-shaped Phase 0 GETs, and sibling roots. Dedupes while preserving priority. | `raw/prewalk-urls.txt`, `raw/route-manifest-candidates.txt` |
| 2 | Drives list through CDP via `prewalk.py`, 4s per URL, follows newly visible in-scope menu links within hard cap, and records requested URL, final URL, outcome, title, profile, and evidence. mitm captures request cascade. | `raw/prewalk-logs/prewalk-a.log`, `raw/auth-route-coverage.jsonl` |
| 3 | Mines the mitm flow for endpoints and status codes, merges with Phase 0's unauth list, diffs out the auth-only surface, appends `discover` + `probe` events to the catalog, rebuilds the tier-1 host list. | `recon-endpoints-authwalk-a.txt`, `-status.txt`, `recon-endpoints-merged.txt`, `recon-endpoints-auth-only.txt`, `tier1-hosts.txt` |
| 4 | Pulls auth-only JS chunks (diffed against Phase 0's), downloads each plus any source map. | `js-urls-authwalk.txt`, `raw/js/authwalk-*.js[.map]`, `source-maps-authwalk.txt` |
| 5 | Collapses the merged endpoint list to shapes (ids, uuids, hashes, JWTs, tx/eth addresses). | `recon-shapes-merged.txt` |
| 6 | OPTIONS/method probing only if official rules explicitly permit automated probing of that exact method on those exact hosts; otherwise `NOT RUN`. When permitted, keep it minimal, obey rate limits, use operator-owned state only, and stop once the method map is proven. | `options-probe-urls.txt` |
| 7 | Emits every count as JSON so walker verdict is mechanical, not hand-tallied. | `raw/walk-counts.json` |

`recon-endpoints-merged.txt` is the canonical endpoint list Phase 2 reads.

## Step 9: Join, and handle blockers

Collect both verdicts. You cannot observe a subagent mid-flight; you act on what they return.

Merge `raw/resource-graph-b.json` into canonical `raw/resource-graph.json` after registrar returns. Keep one object per `(type, owner, id)`, preserve both ownership evidence paths, and retain every gap. Do not convert a registrar gap into absence of relevance.

Validate and seed the expanded operation ledger after walker output is merged. This fails if authenticated additions omit canonical classes or duplicate an existing `(method, url, operation)` record.

```bash
python3 "$OP_CANDIDATE_HELPER" "$YOUR_TARGET_ROOT" seed || exit 1
$EP rebuild
```

First verify every failed B attempt in the registrar verdict has `released=true`, unless its note explicitly says authenticated or uncertain state required it to remain held. Then rebind B to returned `profile_b`, `profile_b_owner`, `auth_method`, `target_account_state`, `capture_mode`, `mfa_method`, `vault_entry_b`, `mfa_vault_entry_b`, `recovery_code_count`, `mfa_relogin_verified`, and `mfa_reusable`. A retry may have succeeded on a different slot, or B may have started without a pre-acquired profile when A used Google or a platform alias. Set `PROFILE_B`, `OWNER_B`, `MFA_METHOD_B`, `VAULT_ENTRY_B`, and `MFA_VAULT_ENTRY_B` to the returned non-secret values, then recompute `CDP_B` and `MITM_B`. Do not release an already-released initial lease again. All contracts and account-index entries must name the winning slot, auth method, target-account state, capture mode, vault entry names, and reusable MFA state, never credential values.

**Re-derive state from disk first.** The subagents ran in their own shells; your variables are stale or unset. Never compute the mode from shell state you did not set yourself.

```bash
R=$YOUR_TARGET_ROOT/raw
AUTH_A_OK=$(jq -r '.authenticated // false' $R/auth-a.json 2>/dev/null || echo false)
AUTH_B_OK=$(jq -r '.authenticated // false' $R/auth-b.json 2>/dev/null || echo false)
AUTH_ONLY_N=$(wc -l < $R/recon-endpoints-auth-only.txt 2>/dev/null || echo 0)
[ -s $R/walk-counts.json ] && cat $R/walk-counts.json
echo "A=$AUTH_A_OK B=$AUTH_B_OK auth_only=$AUTH_ONLY_N"
```

`dump-auth.py` uses credential-name heuristics and writes redacted metadata only, never cookie, token, or storage values. If a subagent returned `auth_a_ok=true` or `auth_b_ok=true` and named a concrete working session cookie or storage-key name, but the corresponding JSON says `authenticated=false`, correct that JSON to `authenticated=true`, add an `authentication_basis` field naming only the credential type or key name, then rerun the block above. Do not override based only on a successful-looking page or a CSRF cookie.

If A's permitted account route failed at Step 4 and no fork happened, these all come back false/0, which is correct: the mode is UNAUTH.

**If the walker returned `thin`:** distinguish the two causes before writing PARTIAL.
- Dead auth (every captured request redirected to `/login`) → check `auth-a.json`; re-login and re-dispatch the walker once only if authenticated live testing is explicitly permitted. Otherwise derive PARTIAL or UNAUTH and record the gate limit.
- Un-provisioned surface (few routes existed to walk) → Step 6 did not actually take. Make one bounded provisioning repair and re-dispatch once. If still thin, select PARTIAL automatically.
- Native-TLS social capture (`capture_mode=cdp-only-native-tls`) → keep the authenticated account, do not re-dispatch expecting a `.flow`, and select at most PARTIAL unless independent evidence proves the small app is fully covered.

**Automatic blocker policy:** paid plans, purchases, bookings, deposits, card funding,
subscriptions, KYC, invite-only access, missing signup, pending or unavailable
platform credentials, expired provisioning mail, deterministic identity rejection,
unavailable SMS/MFA, SSO-only access, thin coverage, and a failed permitted account route is not an intervention reason. Record the exact blocker,
preserve any access already obtained, choose PARTIAL or UNAUTH from actual state,
and continue. Registration succeeding while provisioning silently fails is still
recorded as PARTIAL, not RICH.

**Only CAPTCHA intervention:** fire the notify and ask if a registrar or the
orchestrator records `failure_class=captcha` or `failure_class=anti-bot`, the
challenge remains visible in a held profile, and a human solving it is the only
remaining action that could plausibly change the result. Do not fire for a generic
`blocked` verdict without that evidence.

Then send ONE message and wait only for that actionable CAPTCHA.

```
ACCESS CAPTCHA BLOCKED. Human challenge remains actionable.

Account: {A or B} on pN
Challenge: {captcha or anti-bot vendor, version, iframe host, visible state}
Automated attempts: {none, or exact method with explicit official permission citation}
Failure class: {captcha | anti-bot}

Open your browser handoff interface for profile pN and solve the visible
challenge. Reply `done` so I can capture and re-derive access. Reply `skip` if the
challenge cannot be solved; I will automatically finish PARTIAL or UNAUTH.

Do not expose a shared remote-desktop port. Do not retry or poll while waiting.
```

On reply: `done` → re-run `dump-auth.py` on the affected profile, then rerun the Step 9 state-derivation block so `AUTH_A_OK`, `AUTH_B_OK`, and `AUTH_ONLY_N` are current. `skip` → automatically choose PARTIAL or UNAUTH from actual state and continue to Step 10. Do not accept unrelated missing values through this intervention path.

**Mode is computed from actual outcomes, not from the reply text.**

## Step 10: ACCESS MODE, shared files, contract

```bash
ACCESS_MODE=UNAUTH
if [ "$AUTH_A_OK" = "true" ] || [ "$AUTH_B_OK" = "true" ]; then
  if [ "${AUTH_ONLY_N:-0}" -ge 20 ] && [ "$AUTH_A_OK" = "true" ] && [ "$AUTH_B_OK" = "true" ] \
     && [ "${WINNING_CAPTURE_MODE_A:-mitm}" = "mitm" ]; then
    ACCESS_MODE=RICH
  else
    ACCESS_MODE=PARTIAL
  fi
fi
echo "ACCESS_MODE=$ACCESS_MODE  (A=$AUTH_A_OK B=$AUTH_B_OK auth_only=${AUTH_ONLY_N:-0})"
```

Override only with a stated reason. A genuinely small app can be RICH under 20 auth-only endpoints; a large one at 15 is a thin capture.

**You write all shared files. The subagents wrote none of these.**

### 10a. Non-secret sensitive-findings index

Append non-secret references only, never credential values. Substitute literal non-secret values: a saved file still containing `{PROFILE_A}` is a bug, because the next phase reads it expecting a number. Passwords, TOTP seeds, recovery codes, cookies, and tokens stay only in the operator vault or live browser profile; this index carries vault entry names only.

```markdown
### [PHASE-01] Test Account A
- **Type**: Disposable Test Account Reference
- **Account label**: A
- **Vault entry**: {VAULT_ENTRY_A} (entry name only; username and password stay in the operator vault)
- **MFA method**: {MFA_METHOD_A}
- **MFA vault entry**: {MFA_VAULT_ENTRY_A or not-applicable} (entry name only; TOTP seed and recovery codes stay in the operator vault)
- **Recovery codes issued**: {count / none-issued / not-applicable}
- **MFA re-login verified**: {yes / no; if no, exact limitation}
- **Login URL**: {from auth-a.json post_login_url}
- **Registration URL**: {REG_URL}
- **Session credential location**: {cookie, header, or storage-key name only; never its value}
- **Browser profile**: p{PROFILE_A} (CDP $YOUR_CDP_HOST:{CDP_A}, capture proxy $YOUR_MITM_HOST:{MITM_A})
- **Primary resource**: {PRIMARY_RESOURCE_A}
- **Service**: $TARGET
- **Status**: CONFIRMED VALID
- **Access**: Standard user
- **Notes**: Profile held; do not release until the close-out phase.

### [PHASE-01] Test Account B
{same shape, B values, PRIMARY_RESOURCE_B from the registrar verdict}
```

### 10b. accounts.md

Append confirmed non-secret rows only to `$YOUR_ACCOUNTS_FILE` (labels and vault entry names, never credential values):

```
| {target} | {REG_URL} | {login URL} | A | {VAULT_ENTRY_A} | {non-secret ids; MFA method; MFA vault entry name and recovery-code count when applicable} | p{PROFILE_A} | {standard role; MFA reusable / MFA session-only} |
| {target} | {REG_URL} | {login URL} | B | {VAULT_ENTRY_B} | {non-secret ids; MFA method; MFA vault entry name and recovery-code count when applicable} | p{PROFILE_B} | {standard role; MFA reusable / MFA session-only} |
```

`Browser Profile` is `-` if no profile is held.

### 10c. hunt/phase-01-access.md

Lowercase `{placeholders}` below are fields from the **walker's verdict JSON** (mirrored in `raw/walk-counts.json`). Uppercase `{PROFILE_A}` style are shell values you set yourself. Substitute literals for both; leave no placeholder text in the saved file.

```markdown
# Phase 1: Access, $TARGET
Date: {date}

## ACCESS MODE
{RICH | PARTIAL | UNAUTH}

Phase 2 routes on this value. None of the three stop the target.

## Accounts

| Label | Vault entry | Profile | CDP | mitm | Session credential location | Primary resource |
|-------|-------------|---------|-----|------|-----------------------------|------------------|
| A | {VAULT_ENTRY_A} | p{PROFILE_A} | $YOUR_CDP_HOST:{CDP_A} | $YOUR_MITM_HOST:{MITM_A} | {cookie/header/storage-key name only} | {PRIMARY_RESOURCE_A} |
| B | {VAULT_ENTRY_B} | p{PROFILE_B} | $YOUR_CDP_HOST:{CDP_B} | $YOUR_MITM_HOST:{MITM_B} | {same} | {PRIMARY_RESOURCE_B} |

Both accounts should have their own equivalents for each cross-tenant-relevant object type in resource graph. If one is missing, name exact object gap. Relevant Phase 2 work is PARTIAL until prerequisite exists, not DEAD or N/A.

## MFA access

| Label | Method | MFA vault entry | Recovery codes issued | Re-login verified | Reusable |
|-------|--------|-----------------|-----------------------|-------------------|----------|
| A | {MFA_METHOD_A} | {MFA_VAULT_ENTRY_A / not-applicable} | {count / none-issued / not-applicable} | {yes/no} | {yes/no; session-only reason} |
| B | {MFA_METHOD_B} | {MFA_VAULT_ENTRY_B / not-applicable} | {count / none-issued / not-applicable} | {yes/no} | {yes/no; session-only reason} |

Never copy A's factor into B's row. Vault entry names only: never write a TOTP seed, recovery code, or transient one-time code here.

## Recipe
`hunt/account-creation-process.md` holds the working page sequence, captcha and verification path, winning geo/profile, and the approaches that failed.

## Auth flow observed
- Registration URL: {REG_URL}
- Login URL / API endpoint: {observed from the registration/login mitm flow}
- Auth mechanism: form / OAuth / wallet / hybrid
- Token type: JWT (HS256) / opaque session cookie
- Token rotation: every request / on expiry / fixed
- Refresh endpoint: POST {url}
- Cross-subdomain session cookies: {cookie names and domains from redacted auth-a.json; never values}

## Walk coverage
- Pre-walk URLs visited: {prewalk_n}
- Profile walked: A (p{PROFILE_A}). B untouched; its auth state is saved for Phase 2.
- Authenticated route ledger: `raw/auth-route-coverage.jsonl` ({n navigated, n redirected, n error, n not visited at cap})
- Route sources used: standard SPA, visible menu, route manifest/static JS, operation candidates, resource graph, mitm

| Source | Count |
|---|---|
| Phase 0 unauth shape | {unauth_n} |
| Authwalk | {authwalk_n} |
| Merged (canonical) | {merged_n} |
| Auth-only (diff) | {auth_only_n} |
| Auth-only JS chunks | {new_js_n} |
| Auth-only source maps | {new_maps_n} |

## Top auth-only endpoints (Tier 1 for Phase 2)
- {METHOD URL}; likely {GET-list / POST-create / PATCH-update}

## Resource graph
- A-owned object types: {list with IDs and ownership evidence paths}
- B-owned equivalents: {list with IDs and ownership evidence paths}
- Missing child state: {list with exact prerequisite; relevant Phase 2 rows must be PARTIAL}
- Canonical files: `raw/resource-graph.json`, `raw/resource-graph-b.json`

## Registration diagnostics

| Account | Pass | Profile | Egress | Outcome | Released | Failure signature |
|---------|------|---------|--------|---------|----------|-------------------|
| A | 1 | pN | us-ws | {result} | {yes/no + reason} | {exact} |
| B | 1 | pN | us-ws | {result} | {yes/no + reason from registrar verdict} | {from registrar verdict} |

- Likely failure class: profile-ip | proxy-provider | geo | deterministic | none
- Working configuration: {geo, egress, anti-bot setting}

## Blockers
- Captcha: {provider}, operator-manual where permitted / blocked / not encountered; automated solver only with explicit official permission citation
- Phone verification: {not required / number used / all rejected + reason}
- KYC: {not encountered / REQUIRED}
- Paid plan: {not required / REQUIRED for provisioning}

## Anomalies observed (flagged, not pursued)
{merged from both subagent verdicts; for each possible vulnerability hypothesis, give a local technique-ref or historical-example citation, retrieval status, and first untested Phase 2 angle. Never include credentials, tokens, private object IDs, or response bodies.}

## Files generated
- `raw/auth-a.json`, `raw/auth-b.json`
- `raw/prewalk-urls.txt`, `raw/prewalk-logs/prewalk-a.log`
- `raw/route-manifest-candidates.txt`, `raw/auth-route-coverage.jsonl`
- `raw/recon-endpoints-authwalk-a.txt`, `raw/recon-endpoints-authwalk-status.txt`
- `raw/recon-endpoints-merged.txt` (canonical input for Phase 2)
- `raw/recon-endpoints-auth-only.txt`, `raw/recon-shapes-merged.txt`, `raw/tier1-hosts.txt`
- `raw/js-urls-authwalk.txt`, `raw/js/authwalk-{hash}.js[.map]`, `raw/source-maps-authwalk.txt`
- `raw/options-probe-urls.txt`, `raw/walk-counts.json`
- `raw/operation-candidates.jsonl` (Phase 0 union plus authenticated candidates)
- `raw/resource-graph.json`, `raw/resource-graph-b.json`
- `raw/phase01-helper-sha256.txt` (exact canonical helper revisions used)
- `hunt/account-creation-process.md`
```

**If ACCESS MODE is UNAUTH**, still write the contract, and still produce the canonical inputs Phase 2 expects:

```bash
if [ "$ACCESS_MODE" = "UNAUTH" ]; then
  cp $YOUR_TARGET_ROOT/raw/recon-endpoints.txt \
     $YOUR_TARGET_ROOT/raw/recon-endpoints-merged.txt 2>/dev/null
  : > $YOUR_TARGET_ROOT/raw/recon-endpoints-auth-only.txt
  awk '$NF ~ /^https?:\/\// {print $NF}' $YOUR_TARGET_ROOT/raw/recon-endpoints-merged.txt \
    | awk -F/ '{print $1"//"$3}' | sort -u | head -20 \
    > $YOUR_TARGET_ROOT/raw/tier1-hosts.txt 2>/dev/null
fi

# Stamp final access mode into canonical resource graph, then reject placeholder
# objects, missing category assessments, unproved usable state, and silent B gaps.
[ -s "$YOUR_TARGET_ROOT/raw/resource-graph.json" ] \
  || { echo "ERROR: missing canonical resource graph"; exit 1; }
RESOURCE_GRAPH_TMP=$(mktemp "$YOUR_TARGET_ROOT/raw/resource-graph.json.XXXXXX")
jq --arg mode "$ACCESS_MODE" '.schema_version=1 | .access_mode=$mode' \
  "$YOUR_TARGET_ROOT/raw/resource-graph.json" > "$RESOURCE_GRAPH_TMP" \
  && mv "$RESOURCE_GRAPH_TMP" "$YOUR_TARGET_ROOT/raw/resource-graph.json"
python3 "$RESOURCE_GRAPH_VALIDATOR" "$YOUR_TARGET_ROOT" || exit 1

# Refresh the shared attacker model from actual access, then append any
# trust-boundary correction with `threat-model.py amend --change <JSON>`.
python3 "$THREAT_MODEL_HELPER" "$YOUR_TARGET_ROOT" derive \
  --target-name '{{target_norm}}' --scope '{{scope}}' \
  --access-mode "$ACCESS_MODE" --phase phase-01-access
python3 "$THREAT_MODEL_HELPER" "$YOUR_TARGET_ROOT" validate || exit 1
```

Before Phase 2 handoff, read `raw/threat-model.json`. Derive again with
`--identity '<A or B: actual role and tenant relation>'` for each usable
account, or omit identities when none exists. Append an amendment with
`threat-model.py amend --change '{"text":"<concrete boundary correction>","evidence":["raw/<evidence>"]}'`
for each role or ownership boundary established by the access walk. Correct
Phase 0 inferences that changed. Keep credentials, tokens, TOTP seeds, and
recovery codes only in the operator vault and session material only in the
live browser profile; artifacts carry vault entry names and redacted metadata
only.

## Don't release successful profiles

Phase 2 inherits logged-in state only when authenticated live testing was explicitly permitted and remains permitted. Winning operator-owned authenticated profiles stay leased until close-out; otherwise release them and route local/passive. Release only profiles leased by this phase, always with `--if-owner`.

## Anomalies to flag, not pursue

- Registration response includes an auth token directly (no email gate)
- API silently accepts extra fields (`role: "admin"`, `verified: true`, `kyc_level: 3`)
- Verification token guessable (sequential, short, MD5-of-email)
- Login response returns internal fields (password hash, MFA secret)
- Welcome email leaks internal info
- Admin-only or `/internal/` endpoint reachable from a regular-user UI
- A response showing PII for users other than A/B
- "Generate API key" exposing a full key in the response body

Log a non-secret reference in the sensitive-findings index (source location, credential type, redacted identifier, and operator vault entry name if the operator retained the value there), and note it in the contract. Never copy the secret value into the index or any artifact. Do NOT pursue. Phase 2 owns all of it.

---

## What NOT to do
- Do NOT test for vulnerabilities. Log signals; Phase 2 pursues them.
- Do NOT stop the target because account setup failed. UNAUTH is a productive mode.
- Do NOT dispatch authenticated subagents if the permitted account route failed or live permission is absent. Record PARTIAL/UNAUTH/`BLOCKED` and route to local/passive work.
- Do NOT let a subagent talk to the user, wait on a human, or write a shared file.
- Do NOT report a usable state you did not reach. An account at an onboarding wall is PARTIAL, not RICH.
- Do NOT give B a share of A's resource. It needs its own or cross-tenant testing is impossible.
- Do NOT use real personal email or phone numbers.
- Do NOT use catch-all, social, or platform-alias identities as fallbacks to defeat identity, email-domain, captcha, geo, or abuse controls. Use only the identity route official rules explicitly permit.
- Do NOT register on any host unless official scope explicitly includes that host and official rules explicitly permit account creation there. Sibling hosts are scope candidates only, never scope by association. Flow evidence (redirect, link, form action, API call) does not authorize testing a sibling. Treat a sibling as in scope only when the official program scope explicitly names it or a stated wildcard covers it, and treat each live method on it as allowed only when the official rules explicitly permit that exact method. Otherwise record it as an unverified candidate and do not log in, register, probe, upload, or send state-changing requests there.
- Do NOT KYC test accounts with real documents.
- Do NOT write credentials or secrets to any file, archive, log, screenshot, runbook, or report. Operator vault entry names only; values stay in the vault or live browser profile.
- Do NOT submit forms, click destructive buttons, or log out during the walk.
- Do NOT connect to VNC. Ever.
- Do NOT silently finalise a thin contract.
- Do NOT let a provisioning wall pass without recording it and reducing the access mode. Registration success does not mean the product is usable.

---

## Phase complete: stamp finish time

```bash
$EP rebuild
$EP stats

$YOUR_HUNT_BIN/hunt-phase-event finish \
  '{{platform}}' '{{handle}}' '{{target_norm}}' phase-01-access true
```

---

## Deployed source must match the reviewed commit

HEAD is not deployed. For deployed contracts, verify the deployed source or
bytecode actually matches the repo commit under review before hunting deep,
and record any mismatch in the report. A flawless audit of code that is not
the code holding the funds is a wasted hunt, and a bug in undeployed code is
not a finding.

## Eligibility and cost gate, verified live

Before a program is called free or hunted deep, verify on the official page
or form: submission fee or deposit, any need for the hunter's own funds or
volume, and identity-check stage (join versus submit versus payout). State
each up front with its stage. The operator completes identity checks
personally; identity data never enters chat or files. Read the program page
itself — a listing page's summary never decides scope, rewards, or rules.
