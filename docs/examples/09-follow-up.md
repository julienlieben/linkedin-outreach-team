# Example: Follow-up

All people and companies below are fictional.

**Input:** record `ex-0001` (Maya Chen, VP Sales, Northpath, fictional). First message approved and sent on 2026-12-05: "Congrats on the VP Sales move. Your ramping post stuck with me. How are you onboarding the new SDRs?" No reply after 3 days.

**Output:**

```yaml
followups:
  - step: 1
    send_after_days: 3
    angle: "Useful resource, no ask"
    message: "Maya, we wrote a short guide on SDR ramp time. Happy to send it if useful."
    approval: { status: "pending", approved_by: "", approved_on: "" }
  - step: 2
    send_after_days: 7
    angle: "Sharper question about her first 30 days"
    message: "Different question: what is the one thing you want new SDRs doing in week one?"
    approval: { status: "pending", approved_by: "", approved_on: "" }
```

**Why these angles:** the first message asked a broad question. Step 1 gives something for free. Step 2 narrows the question so it is easier to answer. Neither says "just following up".

**If she replies at any point:** stop the sequence, notify the human, and hand the conversation over.

**If no reply after step 2:** hand to the Multichannel bot with `stage: multichannel`, reason "no reply after 2 LinkedIn follow-ups".
