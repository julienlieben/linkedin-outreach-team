# 01-ad-radar playbook (method details)

Optional reference for `skills/01-ad-radar/SKILL.md`. The SKILL.md is the bot; this file keeps the longer method notes it was built from. Where they differ, the SKILL.md wins.


<!-- from ad-activity-check -->
## Ad activity check

### What to capture per company
- Company name and LinkedIn page or domain
- What the ads promote (product, event, hiring, content), in one line
- First seen date and last seen date, if known
- Number of ads, if known
- Source of the data

### Public source without a tool
- LinkedIn Ad Library: search by advertiser name, open the ad detail page. Some ads show "Paid for by", run dates, impressions range and targeting (mostly ads shown in the EU). Many show none of these.
- Name search is noisy. A company named after a common word or a place returns many unrelated advertisers. Match the advertiser name and logo to the company page, and the "Paid for by" entity when shown. Otherwise mark "ambiguous, not found".
- Record the ad detail URL as the source, and `source_type: public`.
- If no dates are shown, write `published_on: unknown`. Do not infer a start date.

### Reading the signal
- **New in the last 30 days:** a campaign just started. Best timing.
- **Running for months:** steady investment. Reach out around what they keep promoting.
- **Stopped recently:** a change. Reason unknown, so do not assume.

### Angle ideas
- Reference what they are advertising, not their spend.
- Offer something adjacent that helps the same goal.

### Rules
- Facts only. Do not infer budget, results or strategy.
- If you cannot say where the ad was seen, drop the signal.
