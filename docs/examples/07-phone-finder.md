# Example: Phone Finder

All people and numbers below are fictional placeholders.

**Input:** Maya Chen (`ex-0001`, fit score 82), approved by the user for a call after email and LinkedIn. Region: US.

**Phone Finder output:**

```yaml
prospect_id: "ex-0001"
contact:
  phone:
    number: "+1 000 000 0000"
    type: "direct"
    status: "unverified"
    source: "user ran the lookup in their enrichment tool and pasted the result"
    checked_on: "2026-12-04"
```

**Note to user:** the number is unverified, so a call attempt is your decision. Check the rules for calls and texts that apply to you and to the recipient.

**Handoff to Multichannel:** `ex-0001`, phone available, human action only.
