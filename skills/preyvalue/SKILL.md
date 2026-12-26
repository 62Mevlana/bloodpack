---
name: preyvalue
description: Expected-value program selection before any hunt; score candidates, verdict GO, TIMEBOX with a written kill criterion, or NO-GO. The operator gate overrides.
---

# preyvalue — pick prey worth the blood

> OPERATOR GATE OVERRIDE:
> This skill is a method reference, not authorization. The operator gate wins any
> conflict: only operator-approved projects, no auto-submit/auto-report, no
> fees/deposits/disclosure/mainnet/external contact, secrets never written to any
> file. Scoring a program never approves hunting it; the operator decides.
> Live testing is conditional, never assumed: default to local/passive work; production requests, automated probing/scanning, login, account creation, uploads, state-changing actions, and live reproduction require explicit permission in the official program scope/rules for that exact method and asset, operator-owned accounts/data only, non-destructive minimal proof, and stopping once proven. Silence or ambiguity means `NOT RUN`/`BLOCKED`.

## Score before you stalk

Before deep work, score 5–15 candidate programs 1–5 on each axis:

- **Money (×2)** — realistic payout for the severity classes actually reachable,
  read from the program's own reward table, never from third-party rubrics.
- **Scope breadth** — how much verified in-scope surface exists to work.
- **Freshness (×2)** — recent launches, upgrades, or scope additions mean
  unreviewed code; old, heavily audited surface is picked clean.
- **Competition** — hunter count and report volume; crowded programs pay in
  duplicates.
- **Triage speed** — how fast the program answers; silence is a cost.
- **Duplicate risk (×2)** — known-issue length, disclosed-report density,
  how obvious the remaining bug classes are.
- **Fit** — does the stack match the team's proven strengths.
- **Payment trigger** — paid on triage or only on fix; fix-gated payouts can
  wait months.
- **Relationship** — prior accepted reports and working rapport with triage.

Unknown is a risk signal, not a neutral score. Never average-guess a missing
axis; mark it unknown and let it drag the verdict down.

## Expected value, stated plainly

EV = P(valid) × P(not duplicate) × E[bounty | valid]. Write the three numbers
and what evidence backs each. A program with a huge headline bounty and a
near-certain duplicate is worth less than a modest program nobody is hunting.

Low-duplicate classes usually need authenticated state: business-logic and
race conditions, multi-tenant IDOR, hidden mobile APIs. If the reachable
surface is only unauthenticated and heavily scanned, price that in.

## Verdict: GO / TIMEBOX / NO-GO

- **GO** — score and EV justify a full hunt.
- **TIMEBOX** — hunt for a fixed budget with a written kill criterion agreed
  before starting. Kill criteria that work: no interesting authenticated
  surface after the timebox, three duplicates in a row, triage silent past
  the program's stated SLA.
- **NO-GO** — record why and move on. A NO-GO with reasons is a deliverable,
  not a failure.

The score table and verdict go into the round report so the choice can be
audited later. Re-score when scope, rewards, or competition change; a stale
GO is how teams bleed weeks into dead programs.

Pattern paraphrased from tinmarino/vimfiles bugbounty-program-selection
(MIT); no text or code copied.
