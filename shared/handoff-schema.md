# Handoff schema

One record per prospect (or per account before people are found). Every bot reads the whole record and writes only its own block, then sets `stage` to the next step. Nothing is deleted or overwritten by a later bot. Corrections are added as notes.

The record is plain YAML so it works in a chat message, a file, a spreadsheet cell or a CRM note. JSON is fine too.

## Who writes what

| Block | Written by |
|---|---|
| `account`, `source_bots`, `signals` of type `ad_activity`, `hiring`, `local_business` (account level) | 01 Ad Radar, 02 Hiring Radar, 03 Local Finder |
| `profile` (and merging duplicate accounts) | 04 Profiler |
| `approval_channels` | the human, after the Profiler |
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
- After `profiled`, the human sets `approval_channels` (which channels may be used for this person). Email Finder and Phone Finder only run on a channel the human approved.
- `enriched`: email and, for the best prospects, phone are added (optional step).
- CRM Logger does not own a stage. It records the current stage at any point.
- A prospect can leave the pipeline at any stage with `closed` and a `closed_reason`.

## Full record

```yaml
prospect_id: "ex-0001"            # your own id; never reuse
fictional: false                  # true only for demo records
stage: profiled
owner: "your name"                # the human who approves messages
source_bots: ["hiring-radar"]     # every bot that found this account or person: ad-radar | hiring-radar | local-finder | engagers | manual

account:                          # written by the radars; one record per account, merged by the Profiler
  name: ""
  domain: ""                      # from the company's own site, checked
  linkedin_company_url: ""
  hq: ""
  size: ""                        # a range, e.g. "20-50"
  size_source: ""                 # sources often disagree; prefer the company's own statement and say which one you used
  what_they_sell: ""              # one line, from their own site or job posts

signals:                          # buying or context signals, each with evidence
  - type: "hiring"                # ad_activity | hiring | local_business | engagement | job_change | funding | post | event | tech | other
    scope: "account"              # account | person
    detail: ""
    source: ""                    # a URL or the name of the export; where it was seen
    source_type: "public"         # public | connected_tool | pasted_by_user
    published_on: "YYYY-MM-DD"    # when the thing happened (posted, ad started), if known; else "unknown"
    seen_on: "YYYY-MM-DD"         # when the bot or the user saw it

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
  disqualifiers: []               # anything that should stop outreach (competitor, partner, wrong seat, opt-out)

approval_channels:                # set by the human after profiling; bots never set it
  linkedin: false
  email: false
  phone: false
  approved_by: ""

contact:                          # written by 06 Email Finder and 07 Phone Finder
  email:
    address: ""
    status: ""                    # verified | risky | not_found | needs_tool
    source: ""
    checked_on: "YYYY-MM-DD"
  phone:
    number: ""
    type: ""                      # direct | mobile | switchboard
    status: ""                    # verified | unverified | not_found | needs_tool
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
  approval: { status: "pending", approved_by: "", approved_on: "" }   # pending | approved | rejected | blocked (blocked = a required input is missing, e.g. no verified email)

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
  source: ""                      # same values as source_bots
  written_to_crm: false           # true only after the human approved and wrote it

closed_reason: ""
notes: []                         # free text, any bot may append "[bot] note"
```

## Rules

1. Only `approved` messages may be sent, and only by a human or by a tool the human controls. Bots never send, call or text.
2. A bot that is missing an input it needs sets `stage` back to the previous step and writes a `notes` entry saying what is missing.
3. Never put secrets, passwords, tokens or session cookies in a record.
4. Do not store more personal data than needed to write the message and measure the campaign. Honor opt-outs and deletion requests immediately.
5. Email and phone always carry a status and a source. An unverified value is never presented as verified. When the lookup tool is not connected, the status is `needs_tool`, never a guess.
6. One record per account. When two radars find the same company, the Profiler merges them: one `account` block, all signals kept, all bots listed in `source_bots`.
7. Every signal says whether it came from public data, a connected tool, or something the user pasted (`source_type`).
