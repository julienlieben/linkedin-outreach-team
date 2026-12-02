# Example: Warm-up

All people and companies below are fictional.

**Input:** record `ex-0001` (Maya Chen, VP Sales, Northpath, fictional). Angle candidates: job change, hiring. The user's account is 3 years old, active, currently around 10 connection requests per day, no warnings, tool: a LinkedIn outreach tool.

**Warm-up output:**

```yaml
prospect_id: "ex-0001"
fictional: true
stage: ready_to_connect
warmup:
  plan:
    - "Day 1: view profile, follow"
    - "Day 2: like her post about ramping new reps"
    - "Day 4: leave one short, specific comment on that post (human writes or approves)"
    - "Day 5: ready to connect"
  done:
    - "2026-12-01: viewed profile, followed"
    - "2026-12-02: liked post"
    - "2026-12-04: commented: 'The first 30 days matter most, in my experience.'"
  ready: true
  notes: "She liked the comment. Mention the ramp topic in the first message."
```

**Daily totals check:** 4 warm actions and 0 new connection requests today. Well inside the account's current volume. No red flags.

Handoff to Copywriter: record `ex-0001` above.
