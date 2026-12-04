# Example: Ad Radar

All companies below are fictional.

**User:** I sell outbound data to B2B SaaS. ICP: 50-200 employees, North America. Here is a pasted list of companies and ad themes (from a source I can use).

**Ad Radar output (abridged):**

```yaml
- account:
    name: "Northpath (fictional)"
    linkedin_company_url: "https://example.invalid/company/northpath"
  signals:
    - type: "ad_activity"
      detail: "Running ads promoting an SDR onboarding webinar"
      source: "pasted by user from their ad data source"
      seen_on: "2026-12-01"
      timing: "new in the last 30 days"
  angle_idea: "Ramping new SDRs"
- account:
    name: "Brightlane (fictional)"
  signals:
    - type: "ad_activity"
      detail: "Long-running ads for a pricing page"
      source: "pasted by user from their ad data source"
      seen_on: "2026-11-20"
      timing: "running for months"
  angle_idea: "Pricing page conversion"
```

**Summary:** 2 accounts kept, each with a dated source. Handoff to Profiler: the two account records above.
