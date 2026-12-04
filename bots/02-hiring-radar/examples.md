# Example: Hiring Radar

All companies below are fictional.

**User:** I sell a scheduling tool for outbound teams. Look for B2B SaaS companies, 50-200 employees, hiring SDRs. Pasted openings follow (from a source I can use).

**Hiring Radar output (abridged):**

```yaml
- account:
    name: "Northpath (fictional)"
  signals:
    - type: "hiring"
      detail: "3 open SDR roles, posted over the last 3 weeks"
      source: "pasted by user from job-posting data"
      seen_on: "2026-11-30"
      strength: "strong"
  implied_angle: "Ramping new SDRs"
  suggested_seat: "Head of Sales / VP Sales (Profiler to verify)"
- account:
    name: "Brightlane (fictional)"
  signals:
    - type: "hiring"
      detail: "1 SDR role, posted 4 months ago"
      source: "pasted by user"
      seen_on: "2026-08-02"
      strength: "weak"
  implied_angle: "none, signal too old"
```

**Summary:** 1 strong, 1 weak (parked). Handoff to Profiler: the Northpath record.
