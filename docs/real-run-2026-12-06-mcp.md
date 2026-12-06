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
| 05 Engagers | see step 2 | | | | Works (step 2) |
| 06 Email Finder | `find_email`, `verify_email` | CRO of Company H | Work email from ColdIQ data (`match_basis: linkedin_url`), then valid, deliverable, but the domain is accept-all | 0.71 | Works. Mark accept-all as `risky` |
| 07 Phone Finder | `find_phone` | CRO of Company H, `country: "DE"` | No number in ColdIQ data (free), none under a 4-credit cap; providers at 20-35 credits not tried | 0 | See step 2 |
| 12 CRM Logger | | | folk is not on the ColdIQ MCP. HubSpot and Attio are | 0 | See step 2 |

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

# Step 2 (Dec 6, 2026, 9-10 PM Madrid): the three bots that were blocked

Approved budget: 90 credits. **Spent: 1.34 credits.** Same rules: read-only, nothing written anywhere.

| Bot | Tool used | Result | Credits | Verdict |
|---|---|---|---|---|
| 05 Engagers | `call_endpoint` harvestapi `/harvestapi/linkedin/post-comments` (page 1) and `/harvestapi/linkedin/post-reactions` (page 1), on the post that announced these bots | Comments: 46 people, each with name, profile URL, headline, comment text and date. Reactions: 92 people over 2 pages, 50 on page 1, name, URL and headline, reaction type | 0.672 + 0.672 | Works, 25x cheaper than `extract_post_engagement` (about 35 per post, not run) |
| 07 Phone Finder | `find_phone` on 2 decision-makers of Company H | Person 1: no number from any of 6 providers, even with a 35-credit cap, and nothing charged. Person 2 (VP Revenue): one mobile number from ColdIQ data on the first free try | 0 | Works; hit depends on the person |
| 12 CRM Logger | `search_knowledge` + `load_skill "clean-deduplicate-segment-list"` on the ColdIQ MCP; folk | Both ColdIQ calls work and the play exists (free). folk MCP not connected (needs sign-in): its documented tools and API are used in the skill, never called. HubSpot and Attio endpoints exist on the ColdIQ MCP (free), never called | 0 | Partly: dedup verified, folk write path not run |

## 05 Engagers, what the data looked like

- 46 comments returned for a post that LinkedIn showed with 54 at the earlier read: a gap of 8, probably replies or hidden comments. The skill tells the bot to say so.
- 35 of the 46 (76%) were keyword-only ("team" in several spellings): they asked for the asset. 11 wrote a real sentence.
- Every commenter came with a headline, but no company field. About 8 of the 46 worked at the company that supplied the study, and 3 at ColdIQ: they must be dropped before any outreach.
- The reactions endpoint pages 50 people at a time but bills 0.67 per page.

## Friction found and fixed (step 2)

| # | Friction | Fix |
|---|---|---|
| 13 | The skill pointed to a post-engagement tool at 35 credits when a 0.67-credit endpoint existed | Engagers uses harvestapi post-comments and post-reactions first |
| 14 | Engagement rows have no company | Company comes from the headline, then free `enrich_person` for the people kept |
| 15 | Many commenters are the study partner's or the sender's own staff | Engagers drops them before scoring |
| 16 | Big results come back as a pointer | Documented `read_more` with `offset` and `limit` |
| 17 | Phone: a miss under a low cap does not mean no number exists | Tier ladder: free ColdIQ data, then caps of 4, 21 and 35 credits, stop at the first hit |
| 18 | A first miss can be followed by a free hit for the next person | Phone Finder tries each person at tier 0 before asking for paid tiers |
| 19 | The CRM Logger skill named a folk MCP without its tool names | Skill now lists the folk MCP tools from folk's docs (search, create, update, note) and bans the campaign and delete tools |
