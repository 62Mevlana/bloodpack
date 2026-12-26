## What changed?

<!-- Short summary. Link the issue if there is one. -->

## Why?

<!-- The problem this solves for authorized research. -->

## Skills / commands touched

<!-- Example: gatekeeper, bloodpack-core, README -->

## Testing

- [ ] I ran `scripts/guardrail-check.sh --allow-placeholders` and it passed.
- Other checks:

## Gate check

- [ ] The gate is not weakened.
- [ ] Live testing is still allowed only where official scope explicitly permits that exact method on that exact asset.
- [ ] No instruction treats a related host as in scope by association.
- [ ] No auto-submit, auto-disclosure, target contact, fee payment, mainnet action, or access to other people's data was added.
- [ ] Credentials and secrets are still never stored in files, logs, screenshots, reports, or chat.

## Clean-room check

- [ ] No passwords, tokens, cookies, API keys, private keys, seed phrases, MFA seeds, or recovery codes.
- [ ] No real private targets, unpatched findings, private program details, filled-in local config, or personal data.
- [ ] Examples use placeholders, fake hosts, and redacted snippets.

## Notes for reviewers

<!-- Anything tricky, debatable, or worth a second look. -->
