# MCP calls: what is verified, what is left for Jules

Checked on Dec 6, 2026 (two sessions: 3:30 PM and 9 PM Madrid, 8.3 credits in total) against the live ColdIQ MCP (97 tools), on Julien's account. **Run** = called on a real case ([docs/real-run-2026-12-06-mcp.md](docs/real-run-2026-12-06-mcp.md)). **Schema** = tool or endpoint exists, params and price read for free, not run. Prices are the MCP's own figures.

## Common tools

| Call | Status |
|---|---|
| `search_knowledge` | Run |
| `load_skill`: all 11 slugs used here exist in `list_skills` (`paid-ad-activity`, `hiring-job-opening-signals`, `build-local-business-list`, `define-personas-buying-committee`, `find-people-at-target-companies`, `social-content-engagement`, `email-waterfall`, `phone-waterfall`, `clean-deduplicate-segment-list`, plus `person-enrichment`, `research-personalization-waterfall`) | Verified (list) |
| `get_credit_balance`, `get_session_usage`, `get_endpoint_details`, `search_endpoints` | Run (free) |
| `call_endpoint` | Run (harvestapi) |

## Per bot

| Bot | Call | Price (MCP) | Status |
|---|---|---|---|
| 01 | `search_ads` with `platform: "linkedin"`, `search_urls` | 0.21 / ad, refunded on 0 ads | Run, works |
| 01 | `call_endpoint` adyntel POST `/adyntel/linkedin-keyword-search` (`keyword`, `country`, `dateOption`) | 1.85 / call | Schema |
| 01 | `call_endpoint` adyntel POST `/adyntel/linkedin` (`company_domain`, `linkedin_page_id`) | 1.85 / call | Schema |
| 02 | `search_hiring_companies` with `linkedin-jobs-hiring-companies` | 0.735 / job (~3.7 / company) | Run, works |
| 02 | `search_hiring_companies` with TheirStack (default) | 7.56 / company | Estimate only (above test budget) |
| 02 | `call_endpoint` predictleads GET `/predictleads/discover/job_openings` | 2.51 / result | Schema (option in the SKILL.md) |
| 02 | `call_endpoint` theirstack `/theirstack/jobs/search` | per job | Schema (no longer in the SKILL.md) |
| 03 | `search_places` with `provider: "openmart"` | 3.13 / place | Run, works |
| 03 | `search_places` with `provider: "google_maps"` | 0.084 / place | Estimate only |
| 03 | `call_endpoint` openmart POST `/openmart/task/batch/find_people` | 3.13 / name or email, 31.29 / phone | Schema |
| 04 | `find_people` (`dry_run`, `company_linkedin_urls`, `seniorities`) | ColdIQ data 0.154 / person (0 on Unlimited), AI Ark 0.31 | Run, works |
| 04 | `enrich_person` | 0 on Unlimited | Run, works |
| 04 | `call_endpoint` harvestapi GET `/harvestapi/linkedin/profile-posts` | 0.67 / page of 100 | Run, works |
| 04 | `call_endpoint` limadata POST `/limadata/posts` | 7 / post | Schema, replaced (too expensive) |
| 05 | `call_endpoint` harvestapi GET `/harvestapi/linkedin/post-comments` (`post`, `sortBy`, `page`) | 0.67 / page | Run, works (46 comments) |
| 05 | `call_endpoint` harvestapi GET `/harvestapi/linkedin/post-reactions` | 0.67 / page | Run, works (92 reactions, 2 pages) |
| 05 | `extract_post_engagement` + `get_post_engagement_job` | ~35 / post | Schema only, not run (the cheap route works) |
| 05 | `read_more` (large results) | free | Run |
| 06 | `find_email` | 3.5-35 / found (0 from ColdIQ data on Unlimited) | Run, works |
| 06 | `verify_email` | 0.714 | Run, works |
| 06 | `find_emails`, `find_emails_bulk`, `verify_emails_bulk`, `get_bulk_job` | | Exist (tool list), not run |
| 07 | `find_phone` (`coldiq_data_only`, `max_credits` 4, 21, 35, `country`) | 3.08-35 / found, 0 on miss | Run: 1 person, 6 providers, no number (0 credits); 1 person, a mobile from ColdIQ data (0 on Unlimited) |
| 07 | `find_phone_bulk` | | Exists, not run |
| 10 | `call_endpoint` instantly POST `/instantly/leads/add` (`leads`, `campaign_id`, `skip_if_in_campaign`) | free | Schema, never called (a write) |
| 12 | `search_knowledge` + `load_skill "clean-deduplicate-segment-list"` | free | Run, works |
| 12 | folk: not on the ColdIQ MCP (no provider action, no endpoint) | | Confirmed |
| 12 | folk MCP `https://mcp.folk.app/mcp`: `folk_get_workspace_structure`, `folk_search_people`, `folk_search_companies`, `folk_update_person`, `folk_create_person`, `folk_create_note` | folk plan | **Schema only** (from folk's docs): MCP needs sign-in, not connected. Read-only lookup not run. Write path never called |
| 12 | folk API `GET /v1/people` (`filter[emails][eq]`), `POST /v1/people`, `PATCH /v1/people/{personId}`, `POST /v1/notes` | folk plan | Schema only (folk's docs), no API key |
| 12 | `call_endpoint` hubspot `/hubspot/contacts/search`, `PUT /hubspot/contacts`; attio `/attio/people/query`, `PUT /attio/people`, `POST /attio/notes` | free, own key | Exist in `list_provider_actions`; never called (writes) |

## Still to check with Jules

1. Are the tool names from `sdr-18-agents` fine to name in a public repo? (They are all live on the MCP.)
2. Prices for a user **without** Unlimited: `enrich_person`, `find_email` and `find_phone` answered at 0 here.
3. Engagers: we use harvestapi post-comments and post-reactions (0.67 a page) instead of `extract_post_engagement` (~35). Does he prefer another route, or want reactions included?
4. Is "ColdIQ x folk" in the post a planned integration? Today folk is only reachable through the folk MCP.
5. Is 10 rows / 25 credits his approval threshold? (The MCP itself refuses calls of 25+ credits without `max_credits`.)
6. Expandi skills and the Expandi MCP (bots 08-11): names, links, MCP URL and auth (`docs/expandi-skills.md`).
7. folk: once the folk MCP is connected, run one read-only `folk_search_people` and confirm the tool names, then one supervised write.
