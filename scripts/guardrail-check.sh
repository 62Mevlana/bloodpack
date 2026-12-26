#!/usr/bin/env bash
# guardrail-check.sh — static lint for a bloodpack working copy.
#
# Usage:
#   scripts/guardrail-check.sh [/path/to/working-copy] [--allow-placeholders]
#
# Checks (all offline, no network):
#   1. ADAPTATION.md exists in the working copy root.
#   2. No unfilled $YOUR_* / <YOUR_*> placeholders remain in commands/
#      and skills/ (skipped with --allow-placeholders, which exists only
#      for linting the pristine pack as shipped).
#   3. Gate text is present in every command and in bloodpack-core.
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
for arg in "$@"; do
  case "$arg" in
    --allow-placeholders) ALLOW_PLACEHOLDERS=1 ;;
    -h|--help)
      sed -n '2,20p' "$0"
      exit 0
      ;;
    *) ROOT="$arg" ;;
  esac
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
#    ADAPTATION.md, the config example, and this script legitimately name
#    the variables, so only commands/ and skills/ are scanned.
if [ "$ALLOW_PLACEHOLDERS" -eq 1 ]; then
  note "skip: placeholder check (--allow-placeholders; pristine pack only)"
else
  count="$(grep -roE '(\$\{?|<)YOUR_[A-Z][A-Z0-9_]*' \
      "$ROOT/commands" "$ROOT/skills" 2>/dev/null | wc -l | tr -d ' ')"
  if [ "$count" -eq 0 ]; then
    note "ok: no unfilled YOUR_* placeholders in commands/ and skills/"
  else
    bad "$count unfilled YOUR_* placeholder(s) in commands/ and skills/ — adapt the working copy first (see ADAPTATION.md)"
    grep -rhoE 'YOUR_[A-Z][A-Z0-9_]*' "$ROOT/commands" "$ROOT/skills" 2>/dev/null \
      | sort | uniq -c | sort -rn | head -10 | sed 's/^/      /'
  fi
fi

# 3. Gate text present.
gate_phrases=(
  "Official program scope only"
  "Local testing only"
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
  for phrase in "verified scope" "Never auto-submit" "vault" "stop"; do
    if ! grep -qiF "$phrase" "$core"; then
      bad "gate phrase missing in skills/bloodpack-core/SKILL.md: \"$phrase\""
    fi
  done
else
  bad "skills/bloodpack-core/SKILL.md missing"
fi
[ "$fail" -eq 0 ] && note "ok: gate text present in commands and bloodpack-core"

# 4. Secret values and credential-storage instructions.
#    Patterns match values/instructions, not the prohibitions that name
#    them. This script is excluded because it contains the patterns.
secret_pattern='(sk-[A-Za-z0-9_-]{16,}|ghp_[A-Za-z0-9]{20,}|github_pat_[A-Za-z0-9_]{20,}|AKIA[0-9A-Z]{16}|xox[bap]-[A-Za-z0-9-]{10,}|AIza[A-Za-z0-9_-]{20,}|-----BEGIN [A-Z ]*PRIVATE KEY-----|api_key[[:space:]]*=[[:space:]]*"[^"]+")'
hits="$(grep -rInE "$secret_pattern" "$ROOT" \
    --exclude-dir=.git --exclude='guardrail-check.sh' 2>/dev/null | head -20)"
if [ -n "$hits" ]; then
  bad "possible secret value(s) found:"
  printf '%s\n' "$hits" | cut -c1-160 | sed 's/^/      /'
else
  note "ok: no obvious secret values"
fi

storage_pattern='(passwords are allowed|paste the actual password|full credentials|store full .*credentials|TOTP_SECRET_|RECOVERY_CODES_)'
hits="$(grep -rInE "$storage_pattern" "$ROOT/commands" "$ROOT/skills" 2>/dev/null | head -20)"
if [ -n "$hits" ]; then
  bad "credential-storage instruction(s) found — secrets belong in the operator vault only:"
  printf '%s\n' "$hits" | cut -c1-160 | sed 's/^/      /'
else
  note "ok: no credential-storage instructions"
fi

if [ "$fail" -ne 0 ]; then
  note "guardrail-check: FAILED"
  exit 1
fi
note "guardrail-check: PASSED (static lint only — enforcement stays procedural until your controller enforces it)"
exit 0
