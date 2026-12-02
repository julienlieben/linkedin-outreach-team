---
name: benchmark-scorecard
description: Compute acceptance, reply and positive reply rates from raw campaign counts and score them against Expandi's targets of 33%, 20% and 7.5%, then diagnose one lever to change. Use after a batch has had time to run.
---

# Benchmark scorecard

Targets (from Expandi's study of 100,000+ LinkedIn conversations):
- Connection acceptance: 33%
- Reply rate: 20%
- Positive reply rate: 7.5%

## Formulas
- Acceptance rate = accepted / connection requests sent
- Reply rate = replies / first messages sent
- Positive reply rate = positive replies / first messages sent

State your denominators. If the user uses different definitions, note it.

## Status
- At or above target: at or above
- Within about 10% below target (relative): near
- Further below: below

## Diagnosis order (one lever at a time)
1. Acceptance low: look at targeting fit, warm actions before connecting (+30.2% acceptance), account health.
2. Replies low with acceptance fine: look at message length (under 150 characters, +22%), personalization (+54.7%), opener type, number of follow-ups (2 or more, +42%).
3. Replies fine but positive replies low: look at offer fit and the ask, then ICP.
4. All low: start with targeting and signal quality, not copy.

## Sample size
Under about 100 sent, rates are directional only. Say so, and avoid dramatic conclusions.

## Output
A table of rates vs targets, one diagnosis, one next test, and the sample caveat.
