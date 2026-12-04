# 11-campaign-qa playbook (method details)

Optional reference for `skills/11-campaign-qa/SKILL.md`. The SKILL.md is the bot; this file keeps the longer method notes it was built from. Where they differ, the SKILL.md wins.


<!-- from benchmark-scorecard -->
## Benchmark scorecard

Targets (from Expandi's study of 100,000+ LinkedIn conversations):
- Connection acceptance: 33%
- Reply rate: 20%
- Positive reply rate: 7.5%

### Formulas
- Acceptance rate = accepted / connection requests sent
- Reply rate = replies / first messages sent
- Positive reply rate = positive replies / first messages sent

State your denominators. If the user uses different definitions, note it.

### Status
- At or above target: at or above
- Within about 10% below target (relative): near
- Further below: below

### Diagnosis order (one lever at a time)
1. Acceptance low: look at targeting fit, warm actions before connecting (+30.2% acceptance), account health.
2. Replies low with acceptance fine: look at message length (under 150 characters, +22%), personalization (+54.7%), opener type, number of follow-ups (2 or more, +42%).
3. Replies fine but positive replies low: look at offer fit and the ask, then ICP.
4. All low: start with targeting and signal quality, not copy.

### Sample size
Under about 100 sent, rates are directional only. Say so, and avoid dramatic conclusions.

### Output
A table of rates vs targets, one diagnosis, one next test, and the sample caveat.


<!-- from linkedin-safe-limits -->
## LinkedIn safe limits (conservative guidance)

Important: these ranges are conservative guidance written by ColdIQ for this repo. They are not Expandi statistics and they are not official LinkedIn numbers. LinkedIn changes its limits and enforcement without notice. Always check LinkedIn's current rules and your outreach tool's recommended settings, and prefer lower numbers when in doubt.

### Account state first
Ask: how old is the account, how active has it been in the last 3 months, has it ever been warned or restricted, how many requests per day is it doing now.

### Ranges (per account, per day)

| Account state | Connection requests | Messages to connections | Warm actions (views, likes, follows, comments) |
|---|---|---|---|
| New, dormant for months, or recently warned | 0-10, then ramp | 0-20 | a few dozen, spread through the day |
| Active, established, no warnings | about 15-25 | about 30-50 | up to about 100, spread through the day |
| Anything above these | Do not recommend | | |

Weekly connection requests: stay well under 100 for most accounts.

### Ramp for a new or dormant account
- Week 1: profile complete, normal human activity (read, like, comment), no automation.
- Week 2: start with a handful of requests per day.
- Weeks 3-4: add a few per day, only if there are no warnings.
- Hold at the level that stays quiet. Do not chase the ceiling.

### Habits that protect the account
- Spread actions through working hours. Avoid bursts.
- Vary the message text. Do not send identical copies.
- Keep pending requests from piling up. Withdraw old ones.
- Stop for 48 hours at any warning, captcha loop or restriction notice, lower volume, and tell the user.
- One person, one account. Do not share logins.

### Output
A short table: today's allowed totals, planned totals, and the margin left.


<!-- from message-preflight -->
## Message preflight

You check. You never approve and never send.

### Checks for a first LinkedIn message
1. Under 150 characters, counted with spaces
2. Names one real, verifiable detail about the prospect
3. No link, no attachment, no calendar link
4. One clear, easy ask
5. No flattery filler, no generic opener, no fake familiarity
6. Opener type matches the evidence in the record
7. Not identical to other messages in the batch

### Checks for a follow-up
1. Adds something new compared with earlier messages
2. No "just checking in", no guilt, no fake urgency
3. Sequence has at least 2 follow-ups planned
4. Stops at the first reply

### Checks for a Multichannel email
1. Switch is justified by the channel rules
2. Subject under 6 words, body under 80 words
3. Different angle from LinkedIn
4. Opt-out line present
5. Email address came from a legitimate source

### Checks for the batch
1. Warm actions planned or done for each prospect (`warmup` block)
2. Daily volume within the account's safe limits
3. No prospect who was disqualified, opted out, or already contacted recently

### Output
A table: item, pass or fix, the exact change. Finish with: "Ready for human approval" or "Fix first". Nothing goes out until the human sets `approval.status: approved`.
