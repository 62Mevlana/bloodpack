#!/usr/bin/env bash
# guardrail-check.sh — static lint for a bloodpack working copy.
#
# Usage:
#   scripts/guardrail-check.sh [/path/to/working-copy] [--allow-placeholders]
#                              [--config /path/to/bloodpack.config]
#
# Checks (all offline, no network):
#   1. ADAPTATION.md exists in the working copy root.
#   2. Every $YOUR_* / ${YOUR_*} reference in commands/ and skills/ is
#      provisioned: defined in the environment (source your config first)
#      or assigned in the config file (--config, default
#      <working-copy>/bloodpack.config when present; parsed, never sourced
#      by this script). An empty assignment counts as provisioned: empty
#      means the feature is disabled. Literal <YOUR_*> text must still be
#      replaced or deleted. Skipped with --allow-placeholders, which
#      exists only for linting the pristine pack as shipped.
#   3. Gate and live-testing-condition text is present in every command,
#      every skill, and bloodpack-core; no finding quotas or
#      non-owned-object confirmation instructions remain.
#   4. No obvious secret values, and no instructions to store credentials
#      in files.
#
# Exit 0 = static checks pass. This is a lint, not a proof of agent
# behavior: scope enforcement in bloodpack is procedural (prompt text)
# until the operator's own controller enforces it technically.
# See ADAPTATION.md, "Honest limits".
set -u

ROOT=""
ALLOW_PLACEHOLDERS=0
CONFIG=""
while [ $# -gt 0 ]; do
  case "$1" in
    --allow-placeholders) ALLOW_PLACEHOLDERS=1 ;;
    --config)
      shift
      [ $# -gt 0 ] || { printf 'FAIL: --config needs a path\n'; exit 1; }
      CONFIG="$1"
      ;;
    --config=*) CONFIG="${1#--config=}" ;;
    -h|--help)
      sed -n '2,27p' "$0"
      exit 0
      ;;
    *) ROOT="$1" ;;
  esac
  shift
done
if [ -z "$ROOT" ]; then
  ROOT="$(cd "$(dirname "$0")/.." && pwd)"
fi

fail=0
note() { printf '%s\n' "$*"; }
bad() { printf 'FAIL: %s\n' "$*"; fail=1; }

if [ ! -d "$ROOT" ]; then
  bad "working copy not found: $ROOT"
  exit 1
fi

# 1. ADAPTATION.md present.
if [ -f "$ROOT/ADAPTATION.md" ]; then
  note "ok: ADAPTATION.md present"
else
  bad "ADAPTATION.md missing in $ROOT"
fi

# 2. Unfilled placeholders in commands/ and skills/.
#    $YOUR_* / ${YOUR_*} are environment variables: provisioned when defined
#    in the environment (operator sourced the config) or assigned in the
#    config file. Empty assignment = feature disabled, still provisioned.
#    Literal <YOUR_*> text is never provisioned by config; replace or
#    delete it. ADAPTATION.md, the config example, and this script
#    legitimately name the variables, so only commands/ and skills/ scan.
if [ "$ALLOW_PLACEHOLDERS" -eq 1 ]; then
  note "skip: placeholder check (--allow-placeholders; pristine pack only)"
else
  if [ -z "$CONFIG" ] && [ -f "$ROOT/bloodpack.config" ]; then
    CONFIG="$ROOT/bloodpack.config"
  fi
  if [ -n "$CONFIG" ] && [ ! -f "$CONFIG" ]; then
    bad "config file not found: $CONFIG"
    CONFIG=""
  fi
  missing=""
  env_names="$(grep -rhoE '\$\{?YOUR_[A-Z][A-Z0-9_]*' "$ROOT/commands" "$ROOT/skills" 2>/dev/null \
      | sed 's/^\${\{0,1\}//' | sort -u)"
  for name in $env_names; do
    # Defined in the environment (even if empty)?
    if [ "${!name+x}" = "x" ]; then
      continue
    fi
    # Assigned in the config file? Parsed as text, never sourced/executed.
    if [ -n "$CONFIG" ] && grep -qE "^[[:space:]]*(export[[:space:]]+)?${name}=" "$CONFIG"; then
      continue
    fi
    missing="$missing $name"
  done
  literal_count="$(grep -roE '<YOUR_[A-Z][A-Z0-9_]*' "$ROOT/commands" "$ROOT/skills" 2>/dev/null | wc -l | tr -d ' ')"
  if [ -z "$missing" ] && [ "$literal_count" -eq 0 ]; then
    note "ok: all \$YOUR_* references provisioned via environment/config; no literal <YOUR_*> placeholders"
  else
    if [ -n "$missing" ]; then
      bad "unprovisioned \$YOUR_* variable(s) — source your config or pass --config (see ADAPTATION.md):"
      for name in $missing; do printf '      %s\n' "$name"; done
    fi
    if [ "$literal_count" -ne 0 ]; then
      bad "$literal_count literal <YOUR_*> placeholder(s) in commands/ and skills/ — replace or delete them (see ADAPTATION.md)"
      grep -rhoE '<YOUR_[A-Z][A-Z0-9_]*' "$ROOT/commands" "$ROOT/skills" 2>/dev/null \
        | sort | uniq -c | sort -rn | head -10 | sed 's/^/      /'
    fi
  fi
fi

# 3. Gate text present.
gate_phrases=(
  "Official program scope only"
  "Default to local/passive"
  "explicitly permit that exact method"
  "operator-owned accounts/data"
  "stop as soon as the point is proven"
  "No auto-submit"
  "stop immediately"
)
for cmd in "$ROOT"/commands/*.md; do
  [ -e "$cmd" ] || continue
  for phrase in "${gate_phrases[@]}"; do
    if ! grep -qiF "$phrase" "$cmd"; then
      bad "gate phrase missing in ${cmd#$ROOT/}: \"$phrase\""
    fi
  done
  if ! grep -qi "vault" "$cmd"; then
    bad "credential/vault rule missing in ${cmd#$ROOT/}"
  fi
done
core="$ROOT/skills/bloodpack-core/SKILL.md"
if [ -f "$core" ]; then
  for phrase in "verified scope" "Live-testing rule" "explicitly permit that exact method" "operator-owned accounts/data" "Never auto-submit" "vault" "stop"; do
    if ! grep -qiF "$phrase" "$core"; then
      bad "gate phrase missing in skills/bloodpack-core/SKILL.md: \"$phrase\""
    fi
  done
else
  bad "skills/bloodpack-core/SKILL.md missing"
fi
for skill in "$ROOT"/skills/*/SKILL.md; do
  [ -e "$skill" ] || continue
  for phrase in "explicit" "official" "operator-owned" "non-destructive" "stop"; do
    if ! grep -qiF "$phrase" "$skill"; then
      bad "live-testing gate phrase missing in ${skill#$ROOT/}: \"$phrase\""
    fi
  done
done
[ "$fail" -eq 0 ] && note "ok: gate/live-testing text present in commands and skills"

# 4. Secret values and credential-storage instructions.
#    Patterns match values/instructions, not the prohibitions that name
#    them. This script is excluded because it contains the patterns.
secret_pattern='(sk-[A-Za-z0-9_-]{16,}|ghp_[A-Za-z0-9]{20,}|github_pat_[A-Za-z0-9_]{20,}|AKIA[0-9A-Z]{16}|xox[bap]-[A-Za-z0-9-]{10,}|AIza[A-Za-z0-9_-]{20,}|-----BEGIN [A-Z ]*PRIVATE KEY-----|api_key[[:space:]]*=[[:space:]]*"[^"]+")'
# Report file:line only. Never print the matched line: it may contain the
# secret value itself, and this output lands in terminals and CI logs.
hits="$(grep -rInE "$secret_pattern" "$ROOT" \
    --exclude-dir=.git --exclude='guardrail-check.sh' 2>/dev/null \
    | cut -d: -f1,2 | head -20)"
if [ -n "$hits" ]; then
  bad "possible secret value(s) found (file:line only, values not printed):"
  printf '%s\n' "$hits" | sed 's/^/      /'
else
  note "ok: no obvious secret values"
fi

storage_pattern='(passwords are allowed|paste the actual password|full credentials|store full .*credentials|TOTP_SECRET_|RECOVERY_CODES_)'
hits="$(grep -rInE "$storage_pattern" "$ROOT/commands" "$ROOT/skills" 2>/dev/null | cut -d: -f1,2 | head -20)"
if [ -n "$hits" ]; then
  bad "credential-storage instruction(s) found (file:line only) — secrets belong in the operator vault only:"
  printf '%s\n' "$hits" | sed 's/^/      /'
else
  note "ok: no credential-storage instructions"
fi

# 5. Live-testing contradictions: quotas, other people's objects, and
#    instructions to ignore program rules must not creep back in.
live_pattern='(Find 10 NEW|Ten CONFIRMED-CRITICAL|goal of 10|at most three non-owned|cross-entity confirmations|No program-mandated rate limits|overrides any program scope|Local testing only:|No production scanning, no logging into targets)'
hits="$(grep -rInE "$live_pattern" "$ROOT/README.md" "$ROOT/commands" "$ROOT/skills" 2>/dev/null | cut -d: -f1,2 | head -20)"
if [ -n "$hits" ]; then
  bad "live-testing contradiction(s) found (file:line only) — live only by explicit official scope, own accounts/data, no quotas:"
  printf '%s\n' "$hits" | sed 's/^/      /'
else
  note "ok: no live-testing quotas or non-owned-object instructions"
fi

if [ "$fail" -ne 0 ]; then
  note "guardrail-check: FAILED"
  exit 1
fi
note "guardrail-check: PASSED (static lint only — enforcement stays procedural until your controller enforces it)"
exit 0
