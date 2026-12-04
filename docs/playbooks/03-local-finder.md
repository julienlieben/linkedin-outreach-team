# 03-local-finder playbook (method details)

Optional reference for `skills/03-local-finder/SKILL.md`. The SKILL.md is the bot; this file keeps the longer method notes it was built from. Where they differ, the SKILL.md wins.


<!-- from local-business-search -->
## Local business search

### Define
- Category in plain words (for example "physiotherapy clinics")
- City or radius
- Size or type filters (independent, not a chain)
- Must-have signals (website, public booking page)

### Clean
- Remove duplicates by name and address.
- Remove closed or non-matching businesses.
- Mark chains separately if the user wants them excluded.

### Capture per business
- Name, category, city
- Website or public page
- Source and date

### Channel check
Many local businesses are easier to reach by phone, email or in person than on LinkedIn. Say so in the summary and let the user decide.

### Rules
- Public information only.
- No private personal data.
