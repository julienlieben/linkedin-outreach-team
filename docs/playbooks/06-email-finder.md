# 06-email-finder playbook (method details)

Optional reference for `skills/06-email-finder/SKILL.md`. The SKILL.md is the bot; this file keeps the longer method notes it was built from. Where they differ, the SKILL.md wins.


<!-- from verified-email-sourcing -->
## Verified email sourcing

### Before a lookup
- Full name
- Company domain (not just the company name)
- LinkedIn URL, if the tool accepts it
- Confirmation that the prospect is approved for email

### Record the result
```yaml
contact:
  email:
    address: "name@company.invalid"
    status: "verified | risky | not_found"
    source: "tool or method used"
    checked_on: "YYYY-MM-DD"
```

### What moves forward
- `verified`: yes
- `risky`: only on human approval, flagged in the draft
- `not_found`: no. Keep LinkedIn-only for this prospect.

### Rules
- Never present a guessed address as verified.
- Do not mix up prospects with the same name at different companies.
- Remind the user to respect opt-out and local rules for email. This is a reminder, not legal advice.
