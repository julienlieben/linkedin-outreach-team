# Real run through the ColdIQ MCP, Dec 6, 2026 (anonymized)

A test of every bot that depends on the ColdIQ MCP, on one tiny real case each, run on Dec 6, 2026 between 3:30 and 3:40 PM Madrid time. People and companies are replaced by placeholders. Tool names, parameters, prices and outcomes are real.

Rules of the run: read and enrich only, 1-3 rows per bot, no call above about 5 credits, nothing sent, nothing written to any CRM or campaign.

**Total spent: 6.93 credits** (balance before minus balance after), about USD 0.10 at USD 0.0143 a credit. 1.05 of it was held by a first ad search that timed out on the client side.

**Caveat on prices.** The test account has ColdIQ Unlimited, so `find_people`, `enrich_person`, `find_email` and `find_phone` answered from ColdIQ data cost 0 credits. Without Unlimited, ColdIQ data costs 0.154 credits per person found, and paid fallbacks bill their own price (table below).

## Per bot

| Bot | Tool used | Input | Result | Credits | Verdict |
|---|---|---|---|---|---|
| 01 Ad Radar | `search_ads` (`platform: "linkedin"`, `search_urls`) | One company's LinkedIn Ad Library URL, `max_results: 3` | 3 ads: 2 thought-leader video ads (Apr 14 to Jun 20, 2026), 1 single-image ad (Mar 2026), with impressions, targeting, `paidBy` | 0.63 | Works. No "running now" filter: read the dates |
| 02 Hiring Radar | `search_hiring_companies` (`linkedin-jobs-hiring-companies`) | "sales development representative", 20-200 employees, last 7 days, `limit: 1` | Company H (30 employees, software), SDR job posted the same day, job URL | 0.735 | Works. TheirStack (7.56 per company) skipped |
| 03 Local Finder | `search_places` (`provider: "openmart"`) | Independent dental clinics with a website, Austin TX, `limit: 1` | Clinic L: website, 4.9 rating, 768 reviews, one dentist's name, contacts locked | 3.13 | Works. Owner email or phone costs extra |
| 04 Profiler | `find_people`, `enrich_person`, `call_endpoint` harvestapi `/harvestapi/linkedin/profile-posts` | Company H | By domain: the wrong company (same name, another country). By company LinkedIn URL: CTO, CRO, VP Revenue. CRO enriched (title since 2022, 11-50 employees). 7 posts in 3 months, 2 by the CRO (a public-sector conference talk, a hiring post) | 0.67 | Works after a fix: search by company LinkedIn URL |
| 05 Engagers | `extract_post_engagement` exists | | Not run: about 35 credits per post | 0 | Endpoint exists, not tested |
| 06 Email Finder | `find_email`, `verify_email` | CRO of Company H | Work email from ColdIQ data (`match_basis: linkedin_url`), then valid, deliverable, but the domain is accept-all | 0.71 | Works. Mark accept-all as `risky` |
| 07 Phone Finder | `find_phone` | CRO of Company H, `country: "DE"` | No number in ColdIQ data (free), none under a 4-credit cap; providers at 20-35 credits not tried | 0 | Partly: tool works, no number under budget |
| 12 CRM Logger | | | folk is not on the ColdIQ MCP. HubSpot and Attio are | 0 | Not through ColdIQ: use the folk MCP |

## Friction found and fixed

| # | Friction | Fix |
|---|---|---|
| 1 | The job board gave domain A, the people data held domain B for the same company. A domain search returned another company with the same name | Hiring Radar passes `linkedin_url`. Profiler searches `company_linkedin_urls` first and checks each result's company |
| 2 | The cheap LinkedIn Jobs source refuses `countries`, `industries` and `keywords`, and only takes 1 or 7 days | Documented in Hiring Radar: filter afterwards, or use TheirStack (7.56 per company) |
| 3 | A `max_credits` under the reservation (about 10 jobs) is refused at 0 credits | Pass `max_credits` at or above `confirm_with_max_credits` from the estimate |
| 4 | Ad search has no "currently running" filter: the newest ads had ended months earlier | Ad Radar reads `availability.end`: "active" only if it ended in the last 30 days |
| 5 | Thought-leader ads (from an employee's profile) are paid by the company | Keep them, tag `thought_leader` (the old rule dropped them) |
| 6 | A first ad search timed out on the client side but kept running and billing | Check `get_session_usage` before re-running a timed-out call |
| 7 | Posts endpoint from the old wiring (`/limadata/posts`) costs 7 credits a post | Use harvestapi `/harvestapi/linkedin/profile-posts`, 0.67 credits a page; keep only posts by the person |
| 8 | Profile posts mix in company-page reposts and colleagues | Profiler keeps only posts whose author is the person |
| 9 | `enrich_person` already returns a work email | Email Finder checks the record before paying |
| 10 | A verified address on an accept-all domain is not certain | Email Finder marks it `risky` |
| 11 | Profiles carry a `company_phone` that looks like a mobile | Phone Finder never uses it as the person's number |
| 12 | Openmart places come with `contacts_locked: true` | Local Finder says so; owner contacts cost 3.13 per name or email, 31.29 per phone |
