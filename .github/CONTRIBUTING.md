# Contributing

Want to sharpen the pack? Nice. Keep it useful, keep it safe, and keep the gate intact.

## Before you start

- Read the [README](README.md), [ADAPTATION.md](ADAPTATION.md), and the skill or command you want to change.
- Check existing issues and pull requests so we do not duplicate work.
- For a big change, open an issue first and explain the problem, the proposed change, and why it helps authorized research.

## The gate does not move

Contributions must never weaken bloodpack's safety rules. In particular, do not add or change instructions to:

- test outside an official program scope, or treat a related host as in scope by association;
- run live tests by default — live testing stays allowed only where the official scope explicitly permits that exact method on that exact asset, with the operator's own accounts and data;
- access, change, or collect other people's data;
- submit reports, contact targets, pay fees, or disclose findings automatically;
- transact, sign, or deploy on mainnet;
- store credentials or secrets in files, logs, screenshots, reports, or chat;
- evade program rules, rate limits, anti-automation controls, or AI/original-work requirements.

If a change makes a hunt faster by crossing one of those lines, it does not belong here.

## Making a change

1. Fork the repo and create a focused branch.
2. Make the smallest change that solves the problem.
3. Keep the predator voice light and clear. Plain English beats hype, especially in safety rules.
4. Update the README, ADAPTATION guide, command, and skill together when a change affects more than one of them.
5. Run the guardrail check before opening a pull request:

   ```bash
   scripts/guardrail-check.sh --allow-placeholders
   ```

   It must pass. If you adapted a local working copy, also run it without `--allow-placeholders` on that copy and make sure your placeholders are filled in there — not in the pull request.

## Never put this in an issue or pull request

- Passwords, tokens, cookies, API keys, private keys, seed phrases, MFA/TOTP seeds, or recovery codes.
- Real target names tied to private hunts, unpatched findings, private program details, or screenshots with account data.
- Personal data about you or anyone else.
- Filled-in local config, account inventories, evidence folders, or raw hunt artifacts.

Use placeholders, fake example hosts, and redacted snippets instead. Refer to a vault entry by name only; never paste its value.

## Pull requests

- Explain what changed, why, and how you tested it.
- Mention any skill or command whose behavior changes.
- Confirm the guardrail check passes.
- Keep unrelated cleanup out of the same pull request.

Maintainers may ask for changes, split a pull request, or decline work that weakens the gate, even if the idea is clever.

## Reporting bugs and ideas

Use the issue templates. For a security flaw in bloodpack itself, do not open a public issue — follow [SECURITY.md](SECURITY.md).
