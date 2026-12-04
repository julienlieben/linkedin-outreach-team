# Example: Profiler

All people and companies below are fictional.

**User:** I sell a scheduling tool for outbound sales teams. Candidates are in the list below. ICP: VP Sales or Head of Sales Development at B2B SaaS companies with 50-200 employees in North America.

Candidate pasted: Maya Chen, VP Sales, Northpath (fictional). Profile text says she joined Northpath 7 weeks ago, previously at a larger company. Northpath has 3 open SDR roles listed on its jobs page. She posted last week about "ramping new reps faster".

**Profiler output (abridged):**

```yaml
prospect_id: "ex-0001"
fictional: true
stage: profiled
owner: "demo user"
source_bots: ["hiring-radar"]
signals:
  - type: "job_change"
    detail: "Started as VP Sales about 7 weeks ago"
    source: "LinkedIn profile text pasted by user"
    seen_on: "2026-11-30"
  - type: "hiring"
    detail: "3 open SDR roles"
    source: "Northpath jobs page"
    seen_on: "2026-11-30"
  - type: "post"
    detail: "Post about ramping new reps faster"
    source: "LinkedIn, last week"
    seen_on: "2026-11-30"
profile:
  full_name: "Maya Chen"
  title: "VP Sales"
  company: "Northpath (fictional)"
  linkedin_url: "https://example.invalid/in/maya-chen"
  location: "Austin, TX"
  icp_match: "VP Sales, B2B SaaS, 50-200 employees, North America"
  fit_score: 86
  fit_reasons:
    - "Right seat: owns the outbound team"
    - "Company size inside range"
    - "Hiring SDRs now, so ramp time is a live problem"
  angle_candidates:
    - "Job change: new in role, building the team"
    - "Trigger: hiring SDRs, ramp time"
  disqualifiers: []
```

**Summary:** 1 reviewed, 1 handed off, 0 parked. Strongest signal: job change plus hiring.

Handoff to Email Finder and Copywriter: record `ex-0001` above.
