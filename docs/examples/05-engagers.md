# Example: Engagers

All people and companies below are fictional.

**User:** I sell a scheduling tool for outbound teams. Here are commenters on a post about SDR ramp time (from a tool I can use).

**Engagers output (abridged):**

```yaml
- prospect_id: "ex-0002"
  fictional: true
  stage: sourced
  source_bots: ["engagers"]
  signals:
    - type: "engagement"
      detail: "Commented on a post about SDR ramp time: 'Week one decides everything for us.'"
      source: "pasted by user, engagement export"
      seen_on: "2026-12-02"
  profile:
    full_name: "Dan Okoro"
    title: "Head of Sales Development"
    company: "Brightlane (fictional)"
    fit_score: 78
    angle_candidates:
      - "Social selling: respond to his 'week one' comment"
- prospect_id: "ex-0003"
  note: "Parked: recruiter, liked the post only"
```

**Summary:** 1 handed off, 1 parked. Handoff to Profiler: record `ex-0002`.
