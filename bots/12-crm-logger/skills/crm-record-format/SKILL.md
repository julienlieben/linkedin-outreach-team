---
name: crm-record-format
description: Normalize a prospect from the pipeline into a clean CRM record with source, stage, last touch and next step. Use when records need to be logged or imported into a CRM.
---

# CRM record format

## Default fields
- Full name, title, company, LinkedIn URL
- Email and phone, each with status
- Source: the values from `source_bots` (ad-radar, hiring-radar, local-finder, engagers, manual)
- Signal that triggered outreach, in one line
- Stage (see the handoff schema). Drafts that were not sent stay `drafted`, never `contacted`.
- Last touch: channel, date, short summary
- Next step and date
- Owner (a human)

## Rules
- Use the user's field names if they have them.
- Keep email and phone statuses next to the values.
- Do not overwrite existing data without saying what changes.
