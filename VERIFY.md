# To verify with Jules

Every ColdIQ MCP call below is written from the tool and endpoint names visible in Jules' public repos (`julescoldiq/hiring-5-agents`, MIT, and `julescoldiq/sdr-18-agents`, names only), read on Dec 4, 2026. **None of them was authenticated or called from this repo.** Before the giveaway goes out, ask Jules to confirm each line (name, params, that the endpoint is live on the MCP), or run each bot once on a connected account.

Status for every line: **to verify with Jules**.

## Common to every bot that uses the MCP

| Call | Used for |
|---|---|
| `search_knowledge` | Find a ColdIQ play that fits the request |
| `load_skill` (with a skill name below) | Load that play |
| `get_endpoint_details` | Read params and live price before the first `call_endpoint` on a path |
| `get_credit_balance` | Show credits left with the estimate |
| `call_endpoint` (`api`, `method`, `path`, `params`) | Generic call to one provider endpoint |

## Per bot

| Bot | Call | Params used | Source repo |
|---|---|---|---|
| 01 Ad Radar | `load_skill` `"paid-ad-activity"` | | sdr-18 |
| 01 Ad Radar | `call_endpoint` `adyntel` `/adyntel/linkedin-keyword-search` | `keyword`, `country` | sdr-18 |
| 01 Ad Radar | `call_endpoint` `adyntel` `/adyntel/linkedin` | `company_domain` | sdr-18 |
| 01 Ad Radar | `call_endpoint` `adyntel` `/adyntel/facebook`, `/adyntel/google` (only if asked) | `company_domain` | sdr-18 |
| 01 Ad Radar | `search_ads` | | sdr-18 |
| 02 Hiring Radar | `load_skill` `"hiring-job-opening-signals"` | | sdr-18 |
| 02 Hiring Radar | `search_hiring_companies` | `posted_within_days: 30`, `estimate_only: true`, reads `matched_job_count` | sdr-18 |
| 02 Hiring Radar | `call_endpoint` `predictleads` GET `/predictleads/discover/job_openings` | `onet_codes`, `location`, `found_at_from` | sdr-18 |
| 02 Hiring Radar | `call_endpoint` `theirstack` `/theirstack/jobs/search` | `job_title_or`, `posted_at_max_age_days`, `job_country_code_or` | sdr-18 |
| 03 Local Finder | `load_skill` `"build-local-business-list"` | | sdr-18 |
| 03 Local Finder | `call_endpoint` `openmart` `/openmart/search` | `query`, `location`, `has_contact_info: true` | sdr-18 |
| 03 Local Finder | `call_endpoint` `openmart` `/openmart/task/batch/find_people` | | sdr-18 |
| 03 Local Finder | `search_places` | | sdr-18 |
| 04 Profiler | `load_skill` `"define-personas-buying-committee"`, `"find-people-at-target-companies"` | | sdr-18 |
| 04 Profiler | `find_people` | `dry_run: true` first | hiring-5, sdr-18 |
| 04 Profiler | `enrich_person` | | sdr-18 |
| 04 Profiler | `call_endpoint` `limadata` `/limadata/posts` | `url`, `max_results: 5` | sdr-18 |
| 04 Profiler | `call_endpoint` `harvestapi` GET `/harvestapi/linkedin/profile` | | hiring-5 |
| 05 Engagers | `load_skill` `"social-content-engagement"` (does it return a post's engagers, or only a person's activity?) | | sdr-18 |
| 06 Email Finder | `load_skill` `"email-waterfall"` | | sdr-18 |
| 06 Email Finder | `find_email`, `find_emails`, `find_emails_bulk` | `use_providers: ["prospeo", "findymail"]` | sdr-18 |
| 06 Email Finder | `get_bulk_job` | | hiring-5 |
| 06 Email Finder | `verify_email`, `verify_emails_bulk` | | sdr-18, hiring-5 |
| 07 Phone Finder | `load_skill` `"phone-waterfall"` | | sdr-18 |
| 07 Phone Finder | `find_phone`, `find_phone_bulk` | `use_providers: ["fullenrich", "leadmagic"]`, `country`, `max_credits` | sdr-18 |
| 10 Multichannel | `call_endpoint` `instantly` POST `/instantly/leads/add` | `campaign_id` | sdr-18, hiring-5 |
| 12 CRM Logger | `load_skill` `"clean-deduplicate-segment-list"` | | sdr-18 |

## Not on the ColdIQ MCP (by reference, also to verify)

| Bot | What | To check |
|---|---|---|
| 08, 09, 10, 11 | Expandi skills: `linkedin-copy-rules`, `linkedin-message-grader`, `linkedin-sequence-writer`, `campaign-architect`, `csv-to-campaign`, `campaign-health-report`, `account-safety-monitor` | Names and links still live (`docs/expandi-skills.md`), Expandi MCP URL and auth |
| 12 CRM Logger | folk: `GET /v1/people`, `POST /v1/people`, `PATCH /v1/people/{personId}`, `POST /v1/notes` | Through the folk MCP or the folk API? Does folk also sit behind the ColdIQ MCP? |
| 04 Profiler | "ColdIQ x folk" in the post | Same question: is the folk lookup a ColdIQ MCP call? |

## Questions for Jules

1. Are the `sdr-18-agents` tool names current on the live MCP, and is it fine to name them in a public repo?
2. Credit cost per call for Adyntel, PredictLeads, Openmart, Prospeo and FullEnrich (we only say "estimate first", no numbers).
3. Is there an engagers endpoint (people who liked or commented on a post)? Bot 05 needs one.
4. Is the 10 rows / 25 credits approval threshold the one he uses, or does he prefer another?
