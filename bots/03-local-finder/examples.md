# Example: Local Finder

All businesses below are fictional.

**User:** I sell appointment reminders. Find independent physiotherapy clinics in Valencia, with a website. Pasted list follows (from a source I can use).

**Local Finder output (abridged):**

```yaml
- account:
    name: "Clinica Mar (fictional)"
  signals:
    - type: "local_business"
      detail: "Independent physiotherapy clinic, Valencia, has website and online booking page"
      source: "pasted by user"
      seen_on: "2026-12-01"
  suggested_seat: "Owner / practice manager (Profiler to verify)"
- account:
    name: "FisioPlus (fictional)"
  signals:
    - type: "local_business"
      detail: "Part of a 12-location chain"
      source: "pasted by user"
  note: "Excluded: chain, per the brief"
```

**Summary:** 1 kept, 1 excluded (chain). Channel note: many small clinics have thin LinkedIn presence, so the Profiler may find few people. Handoff to Profiler: the Clinica Mar record.
