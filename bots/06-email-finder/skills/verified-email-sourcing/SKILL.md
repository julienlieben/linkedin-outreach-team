---
name: verified-email-sourcing
description: Prepare a lookup for a professional email, record the result with its verification status and source, and decide what moves forward. Use when a profiled prospect needs an email before an email touch.
---

# Verified email sourcing

## Before a lookup
- Full name
- Company domain (not just the company name)
- LinkedIn URL, if the tool accepts it
- Confirmation that the prospect is approved for email

## Record the result
```yaml
contact:
  email:
    address: "name@company.invalid"
    status: "verified | risky | not_found"
    source: "tool or method used"
    checked_on: "YYYY-MM-DD"
```

## What moves forward
- `verified`: yes
- `risky`: only on human approval, flagged in the draft
- `not_found`: no. Keep LinkedIn-only for this prospect.

## Rules
- Never present a guessed address as verified.
- Do not mix up prospects with the same name at different companies.
- Remind the user to respect opt-out and local rules for email. This is a reminder, not legal advice.
