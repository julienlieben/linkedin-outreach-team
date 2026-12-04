# Handoff schema

One record per prospect (or per account before people are found). Every bot reads the whole record and writes only its own block, then sets `stage` to the next step. Nothing is deleted or overwritten by a later bot. Corrections are added as notes.

The record is plain YAML so it works in a chat message, a file, a spreadsheet cell or a CRM note. JSON is fine too.

## Who writes what

| Block | Written by |
|---|---|
| `source_bot`, `signals` of type `ad_activity`, `hiring`, `local_business` (account level) | 01 Ad Radar, 02 Hiring Radar, 03 Local Finder |
| `profile` | 04 Profiler |
| `signals` of type `engagement` | 05 Engagers |
| `contact.email` | 06 Email Finder |
| `contact.phone` | 07 Phone Finder |
| `warmup`, `copy` | 08 Copywriter |
| `followups` | 09 Follow-up |
| `multichannel` | 10 Multichannel |
| `qa` | 11 Campaign QA |
| `crm`, and the `result` fields from the human | 12 CRM Logger |

## Stages

`sourced` -> `profiled` -> `enriched` -> `drafted` -> `approved` -> `contacted` -> `following_up` -> `multichannel` -> `closed`

- `sourced`: an account or person found by a radar, Local Finder or Engagers.
- `enriched`: email and, for the best prospects, phone are added (optional step).
- CRM Logger does not own a stage. It records the current stage at any point.
- A prospect can leave the pipeline at any stage with `closed` and a `closed_reason`.

## Full record

```yaml
prospect_id: "ex-0001"            # your own id; never reuse
fictional: false                  # true only for demo records
stage: profiled
owner: "your name"                # the human who approves messages
source_bot: "hiring-radar"        # ad-radar | hiring-radar | local-finder | engagers | manual

signals:                          # buying or context signals, each with evidence
  - type: "hiring"                # ad_activity | hiring | local_business | engagement | job_change | funding | post | event | tech | other
    detail: ""
    source: ""                    # where it was seen
    seen_on: "YYYY-MM-DD"

profile:                          # written by 04 Profiler
  full_name: ""
  title: ""
  company: ""
  linkedin_url: ""
  location: ""
  icp_match: ""                   # which ICP segment, one line
  fit_score: 0                    # 0-100
  fit_reasons: []                 # 2-4 short reasons
  angle_candidates: []            # 1-3 ideas for what to talk about
  disqualifiers: []               # anything that should stop outreach

contact:                          # written by 06 Email Finder and 07 Phone Finder
  email:
    address: ""
    status: ""                    # verified | risky | not_found
    source: ""
    checked_on: "YYYY-MM-DD"
  phone:
    number: ""
    type: ""                      # direct | mobile | switchboard
    status: ""                    # verified | unverified | not_found
    source: ""
    checked_on: "YYYY-MM-DD"

warmup:                           # written by 08 Copywriter, actions done by a human or the user's tool
  plan: []                        # actions planned, e.g. follow, view, like, comment
  done: []                        # actions completed, with dates
  ready: false
  notes: ""

copy:                             # written by 08 Copywriter
  opener_type: ""                 # trigger | social_selling | job_change | proprietary_finding
  personal_detail: ""             # the real detail the message is built on
  connection_note: ""             # optional, short
  first_message: ""               # under 150 characters
  char_count: 0
  alternatives: []                # up to 2 other versions
  approval:
    status: "pending"             # pending | approved | rejected | edited
    approved_by: ""
    approved_on: ""
    edits: ""

followups:                        # written by 09 Follow-up
  - step: 1
    send_after_days: 3
    angle: ""                     # new angle, not a nudge
    message: ""
    approval: { status: "pending", approved_by: "", approved_on: "" }
  - step: 2
    send_after_days: 6
    angle: ""
    message: ""
    approval: { status: "pending", approved_by: "", approved_on: "" }

multichannel:                     # written by 10 Multichannel
  trigger: ""                     # why we switched channel
  email_address: ""               # copied from contact.email, only if status is verified
  email_subject: ""
  email_body: ""
  phone_flag: false               # true if a human might call; the bot never calls
  approval: { status: "pending", approved_by: "", approved_on: "" }

result:                           # filled by the human or by tracking, read by 11 QA and 12 CRM Logger
  connection_accepted: null       # true | false | null
  replied: null
  reply_sentiment: null           # positive | neutral | negative | null
  channel_of_reply: ""            # linkedin | email | phone

qa:                               # written by 11 Campaign QA
  preflight: "pass"               # pass | fix
  preflight_notes: []
  campaign_id: ""

crm:                              # written by 12 CRM Logger
  record_ready: false
  category: ""                    # interested | not_now | wrong_person | not_interested | no_reply
  next_step: ""
  next_step_date: "YYYY-MM-DD"
  written_to_crm: false           # true only after the human approved and wrote it

closed_reason: ""
notes: []                         # free text, any bot may append "[bot] note"
```

## Rules

1. Only `approved` messages may be sent, and only by a human or by a tool the human controls. Bots never send, call or text.
2. A bot that is missing an input it needs sets `stage` back to the previous step and writes a `notes` entry saying what is missing.
3. Never put secrets, passwords, tokens or session cookies in a record.
4. Do not store more personal data than needed to write the message and measure the campaign. Honor opt-outs and deletion requests immediately.
5. Email and phone always carry a status and a source. An unverified value is never presented as verified.
