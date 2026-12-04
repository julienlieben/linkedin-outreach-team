# 07-phone-finder playbook (method details)

Optional reference for `skills/07-phone-finder/SKILL.md`. The SKILL.md is the bot; this file keeps the longer method notes it was built from. Where they differ, the SKILL.md wins.


<!-- from mobile-number-sourcing -->
## Mobile number sourcing

### Eligibility
- Fit score is high (use the team's own bar, for example 75 or more).
- A human approved this prospect for phone or text.
- The region is known and the user has considered the local rules.

### Record
```yaml
contact:
  phone:
    number: "+00 000 000 000"
    type: "direct | mobile | switchboard"
    status: "verified | unverified | not_found"
    source: "tool or method used"
    checked_on: "YYYY-MM-DD"
```

### Rules
- Business numbers first.
- If the number type is unclear, say so.
- Never present an unverified number as verified.
- Remind the user of local rules about calls and texts. This is a reminder, not legal advice.
