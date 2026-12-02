# Handoff schema

One record per prospect. Every bot reads the whole record and writes only its own block, then sets `stage` to the next bot. Nothing is deleted or overwritten by a later bot; corrections are added as notes.

The record is plain YAML so it works in a chat message, a file, a spreadsheet cell or a CRM note. JSON is fine too.

## Stages

`profiled` -> `warming` -> `ready_to_connect` -> `drafted` -> `approved` -> `contacted` -> `following_up` -> `relay` -> `closed`

A prospect can leave the pipeline at any stage with `closed` and a `closed_reason`.

## Full record

```yaml
prospect_id: "ex-0001"            # your own id; never reuse
fictional: false                  # true only for demo records
stage: profiled
owner: "your name"                # the human who approves messages

profile:                          # written by 01 Profiler
  full_name: ""
  title: ""
  company: ""
  linkedin_url: ""
  location: ""
  icp_match: ""                   # which ICP segment, one line
  fit_score: 0                    # 0-100
  fit_reasons: []                 # 2-4 short reasons
  signals:                        # buying or context signals, each with evidence
    - type: "job_change"          # job_change | hiring | funding | post | event | tech | other
      detail: ""
      source: ""                  # where it was seen
      seen_on: "YYYY-MM-DD"
  angle_candidates: []            # 1-3 ideas for what to talk about
  disqualifiers: []               # anything that should stop outreach

warmup:                           # written by 02 Warm-up
  plan: []                        # actions planned, e.g. follow, view, like, comment
  done: []                        # actions completed, with dates
  ready: false                    # true when warm actions are done
  notes: ""

copy:                             # written by 03 Copywriter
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

followups:                        # written by 04 Follow-up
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

relay:                            # written by 05 Multichannel Relay
  trigger: ""                     # why we switched channel
  email_address: ""               # only if obtained legitimately
  email_subject: ""
  email_body: ""
  approval: { status: "pending", approved_by: "", approved_on: "" }

result:                           # filled by the human or by tracking, read by 06 QA
  connection_accepted: null       # true | false | null
  replied: null
  reply_sentiment: null           # positive | neutral | negative | null
  channel_of_reply: ""            # linkedin | email

qa:                               # written by 06 Campaign QA
  preflight: "pass"               # pass | fix
  preflight_notes: []
  campaign_id: ""

closed_reason: ""
notes: []                         # free text, any bot may append "[bot] note"
```

## Rules

1. Only `approved` messages may be sent, and only by a human or by a tool the human controls. Bots never send.
2. A bot that is missing an input it needs sets `stage` back to the previous bot and writes a `notes` entry saying what is missing.
3. Never put secrets, passwords, tokens or session cookies in a record.
4. Do not store more personal data than needed to write the message and measure the campaign. Honor opt-outs and deletion requests immediately.
