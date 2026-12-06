# MCP calls: what is verified, what is left for Jules

Checked on Dec 6, 2026 against the live ColdIQ MCP (97 tools), on Julien's account. **Run** = called on a real case ([docs/real-run-2026-12-06-mcp.md](docs/real-run-2026-12-06-mcp.md)). **Schema** = tool or endpoint exists, params and price read for free, not run. Prices are the MCP's own figures.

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
| 05 | `extract_post_engagement` + `get_post_engagement_job` | ~35 / post | Schema, not run (above test budget) |
| 06 | `find_email` | 3.5-35 / found (0 from ColdIQ data on Unlimited) | Run, works |
| 06 | `verify_email` | 0.714 | Run, works |
| 06 | `find_emails`, `find_emails_bulk`, `verify_emails_bulk`, `get_bulk_job` | | Exist (tool list), not run |
| 07 | `find_phone` (`coldiq_data_only`, `max_credits`, `country`) | 3.08-35 / found, 0 on miss | Run, no number found |
| 07 | `find_phone_bulk` | | Exists, not run |
| 10 | `call_endpoint` instantly POST `/instantly/leads/add` (`leads`, `campaign_id`, `skip_if_in_campaign`) | free | Schema, never called (a write) |
| 12 | folk | | **Not on the ColdIQ MCP** (no provider action, no endpoint) |
| 12 | `call_endpoint` hubspot / attio | free, own key | Exist; writes never called |

## Still to check with Jules

1. Are the tool names from `sdr-18-agents` fine to name in a public repo? (They are all live on the MCP.)
2. Prices for a user **without** Unlimited: `enrich_person`, `find_email` and `find_phone` answered at 0 here.
3. `extract_post_engagement` at ~35 credits per post: is there a cheaper engagers route he uses?
4. Is "ColdIQ x folk" in the post a planned integration? Today folk is only reachable through the folk MCP.
5. Is 10 rows / 25 credits his approval threshold? (The MCP itself refuses calls of 25+ credits without `max_credits`.)
6. Expandi skills and the Expandi MCP (bots 08-11): names, links, MCP URL and auth (`docs/expandi-skills.md`).
