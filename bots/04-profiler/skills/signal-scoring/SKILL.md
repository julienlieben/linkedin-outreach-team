---
name: signal-scoring
description: Score a prospect 0-100 on fit and timing from evidence-backed signals such as job changes, hiring, funding and recent posts. Use after the ICP is set and before handing a prospect to the next bot.
---

# Signal scoring

Score = fit (0-60) + timing (0-40). Always show the arithmetic.

## Fit (0-60)
- Seat matches the ICP exactly: up to 25
- Company matches size, region, industry: up to 20
- Situation matches the ICP "situation": up to 15

## Timing (0-40)
Add points only for signals with a source and a date.
- Job change in the last 90 days: up to 15
- Hiring for roles your offer supports: up to 10
- Relevant public post or comment in the last 30 days: up to 8
- Funding, launch, expansion or a tech change in the last 90 days: up to 7

Older signals count for less. If a signal is older than 6 months, give it at most 2 points.

## Thresholds
- 80+: priority, personalize deeply
- 60-79: good, standard personalization
- Below 60: park, keep the reason

## Rules
- No source, no points.
- A disqualifier overrides the score. Park the prospect.
- Do not score on guesses about personality or intent.
