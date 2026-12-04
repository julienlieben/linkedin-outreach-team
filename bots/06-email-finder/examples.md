# Example: Email Finder

All people and addresses below are fictional (`.invalid` domains).

**Input (from Profiler):** Maya Chen, VP Sales, Northpath (fictional), domain `northpath.invalid`. The user confirmed she is approved for email follow-up.

**Email Finder output:**

```yaml
prospect_id: "ex-0001"
contact:
  email:
    address: "maya.chen@northpath.invalid"
    status: "verified"
    source: "user ran the lookup in their email-finding tool and pasted the result"
    checked_on: "2026-12-04"
```

**Second prospect:** Dan Okoro, Brightlane (fictional). Result: `risky` (the domain accepts all addresses). Not moved forward until the human says so.

**Handoff to Copywriter:** `ex-0001` with a verified email.
