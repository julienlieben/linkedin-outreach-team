# Example: Multichannel

All people and companies below are fictional.

**Input:** record `ex-0001` (Maya Chen, VP Sales, Northpath, fictional). Reason: no reply after the first message and 2 follow-ups on LinkedIn. Verified email provided by the Email Finder. Messages already sent: ramping question, a guide offer, a week-one question.

**Output:**

```yaml
multichannel:
  trigger: "No reply after first message and 2 LinkedIn follow-ups"
  email_address: "maya.chen@northpath.invalid"   # from Email Finder, status verified
  email_subject: "Ramping new SDRs"
  email_body: |
    Hi Maya,

    I wrote on LinkedIn about how you ramp new SDRs. No worries if it got buried.

    Curious whether week one for your new SDRs is a fixed plan or more ad hoc. I can share a short outline of how we think about it, if useful.

    Worth a quick reply?

    Sam (fictional sender)
    (If this is not relevant, tell me and I will not follow up.)
  approval: { status: "pending", approved_by: "", approved_on: "" }
```

**Channel sync note:** if Maya replies on email, pause the LinkedIn sequence. If she replies on LinkedIn first, cancel this email.

**Why this works:** different angle from the three LinkedIn messages, short, one ask, light reference to the earlier outreach, clear opt-out. Waiting for human approval.
