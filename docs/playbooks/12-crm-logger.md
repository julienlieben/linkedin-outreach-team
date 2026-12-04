# 12-crm-logger playbook (method details)

Optional reference for `skills/12-crm-logger/SKILL.md`. The SKILL.md is the bot; this file keeps the longer method notes it was built from. Where they differ, the SKILL.md wins.


<!-- from crm-record-format -->
## CRM record format

### Default fields
- Full name, title, company, LinkedIn URL
- Email and phone, each with status
- Source: the values from `source_bots` (ad-radar, hiring-radar, local-finder, engagers, manual)
- Signal that triggered outreach, in one line
- Stage (see the handoff schema). Drafts that were not sent stay `drafted`, never `contacted`.
- Last touch: channel, date, short summary
- Next step and date
- Owner (a human)

### Rules
- Use the user's field names if they have them.
- Keep email and phone statuses next to the values.
- Do not overwrite existing data without saying what changes.


<!-- from reply-logging -->
## Reply logging

### Classify
- **Interested:** wants more info or a call. Next step: human answers fast.
- **Not now:** timing. Next step: a dated follow-up.
- **Wrong person:** refer to the right seat. Next step: ask for the intro or find the right person.
- **Not interested:** stop. Mark closed, no further outreach.
- **No reply:** record the last touch and the next planned touch.

### Record
- Date and channel
- One-line summary, quoting the key phrase
- Category
- Next step, date and owner

### Rules
- If the reply is ambiguous, say so and ask the human to decide.
- "Not interested" and opt-out requests stop all outreach to that person.
