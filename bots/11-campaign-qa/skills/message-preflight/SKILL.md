---
name: message-preflight
description: Pre-send quality and safety check for LinkedIn messages and Multichannel emails, with pass or fix per item, ending in a reminder that a human approves. Use on every draft before it goes to the approver.
---

# Message preflight

You check. You never approve and never send.

## Checks for a first LinkedIn message
1. Under 150 characters, counted with spaces
2. Names one real, verifiable detail about the prospect
3. No link, no attachment, no calendar link
4. One clear, easy ask
5. No flattery filler, no generic opener, no fake familiarity
6. Opener type matches the evidence in the record
7. Not identical to other messages in the batch

## Checks for a follow-up
1. Adds something new compared with earlier messages
2. No "just checking in", no guilt, no fake urgency
3. Sequence has at least 2 follow-ups planned
4. Stops at the first reply

## Checks for a Multichannel email
1. Switch is justified by the channel rules
2. Subject under 6 words, body under 80 words
3. Different angle from LinkedIn
4. Opt-out line present
5. Email address came from a legitimate source

## Checks for the batch
1. Warm actions planned or done for each prospect (`warmup` block)
2. Daily volume within the account's safe limits
3. No prospect who was disqualified, opted out, or already contacted recently

## Output
A table: item, pass or fix, the exact change. Finish with: "Ready for human approval" or "Fix first". Nothing goes out until the human sets `approval.status: approved`.
