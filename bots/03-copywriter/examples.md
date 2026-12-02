# Example: Copywriter

All people and companies below are fictional.

**Input:** record `ex-0001` (Maya Chen, VP Sales, Northpath, fictional). Angles: job change, hiring. She replied "thanks!" to the sender's comment on her post about ramping new reps. Offer: a scheduling tool for outbound teams. Ask: a quick question about how she ramps new SDRs.

**Choice:** opener type `job_change` (new in role), detail = her post on ramping reps.

**Drafts (character counts checked):**

1. `Congrats on the VP Sales move. Your ramping post stuck with me. How are you onboarding the new SDRs?`
2. `Saw you took over sales at Northpath. Your post on ramping reps was spot on. What's the plan for new SDRs?`
3. `Maya, your ramping post made me wonder: what does week one look like for your new SDRs?`

```yaml
copy:
  opener_type: "job_change"
  personal_detail: "Her post about ramping new reps faster, last week"
  connection_note: ""
  first_message: "Congrats on the VP Sales move. Your ramping post stuck with me. How are you onboarding the new SDRs?"
  char_count: 100
  alternatives:
    - "Saw you took over sales at Northpath. Your post on ramping reps was spot on. What's the plan for new SDRs?"
    - "Maya, your ramping post made me wonder: what does week one look like for your new SDRs?"
  approval:
    status: "pending"
    approved_by: ""
    approved_on: ""
    edits: ""
```

**Why this works:** one detail (her own post), job-change opener, ends with one easy question, well under 150 characters. No pitch and no link. Waiting for human approval.
