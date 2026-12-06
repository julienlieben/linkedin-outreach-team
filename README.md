# LinkedIn Outreach Team: 12 Grok Bots

12 bots for LinkedIn outreach, one job each, from the Dec 3, 2026 post "Grok Bot just changed LinkedIn outreach forever". Built by ColdIQ. Data through the hosted ColdIQ MCP. Copy rules from Expandi's study of 100,000+ LinkedIn conversations. Every message stays a draft until a human approves it.

Works in Grok Bot, Grok Build, Claude Code, Cursor and Codex.

## Minimal path (start here)

Five bots that work first. 02 and 04 need only the ColdIQ MCP; 08, 09 and 11 need nothing.

| Step | Bot | Example |
|---|---|---|
| 1 | [02 Hiring Radar](skills/02-hiring-radar/SKILL.md) | `/02-hiring-radar B2B SaaS, 20-200 employees, US and Europe, hiring SDRs in the last 30 days` |
| 2 | [04 Profiler](skills/04-profiler/SKILL.md) | `/04-profiler the 5 best accounts above, find the VP Sales or Head of Sales` |
| 3 | [08 Copywriter](skills/08-copywriter/SKILL.md) | `/08-copywriter first DM for these 3, our offer: we build outbound systems for B2B teams` |
| 4 | [09 Follow-up](skills/09-follow-up/SKILL.md) | `/09-follow-up 2 follow-ups for the approved DMs` |
| 5 | [11 Campaign QA](skills/11-campaign-qa/SKILL.md) | `/11-campaign-qa preflight these drafts` |

In Grok Bot, send the same line to the bot without the slash name. You read and approve every draft, then send it yourself.

## Install in 2 steps

### 1. Connect the ColdIQ MCP

Server URL: `https://mcp.coldiq.com/mcp`. It signs in with your ColdIQ account (OAuth). No API key to paste, nothing secret in this repo.

- **Grok Bot**: in a chat, ask `Add this MCP server: https://mcp.coldiq.com/mcp` and sign in when asked.
- **Claude Code**: `claude mcp add --transport http coldiq https://mcp.coldiq.com/mcp` (or open Claude Code in this folder: `.mcp.json` is here).
- **Cursor**: Settings > MCP > Add server with that URL, or `./install.sh cursor` (copies `install/cursor-mcp.json`).
- **Codex**: add `install/codex-config.toml` to `~/.codex/config.toml`, then `codex mcp login coldiq`.

### 2. Load the bots

- **Grok Bot**: one Bot per agent, one paste each: its `SKILL.md`. See [grok-bot/IMPORT.md](grok-bot/IMPORT.md).
- **Grok Build**: `grok plugin install [REPO_URL]` (bundles the 12 skills and the ColdIQ MCP).
- **Claude Code**: `./install.sh claude` copies the 12 skills to `~/.claude/skills/`.
- **Cursor**: `./install.sh cursor` writes them to `.cursor/rules/`.
- **Codex**: `./install.sh codex` writes one `AGENTS.md`.

Optional: Expandi's skills and MCP for bots 08-11 ([docs/expandi-skills.md](docs/expandi-skills.md)), folk for bot 12.

## The 12 operators

| # | Bot | What it does | Runs on |
|---|---|---|---|
| 1 | [Ad Radar (Adyntel)](skills/01-ad-radar/SKILL.md) | Companies running ads right now on LinkedIn | ColdIQ MCP (LinkedIn Ad Library, Adyntel) |
| 2 | [Hiring Radar (PredictLeads)](skills/02-hiring-radar/SKILL.md) | Companies hiring SDRs or growth roles | ColdIQ MCP (LinkedIn Jobs, TheirStack) |
| 3 | [Local Finder (Openmart)](skills/03-local-finder/SKILL.md) | Shops, clinics and agencies by city | ColdIQ MCP (Openmart) |
| 4 | [Profiler (ColdIQ x folk)](skills/04-profiler/SKILL.md) | The right people at every account | ColdIQ MCP (people data, LinkedIn posts), folk MCP optional |
| 5 | [Engagers (ColdIQ)](skills/05-engagers/SKILL.md) | People who like and comment on posts in your niche | ColdIQ MCP (HarvestAPI post comments and reactions, ~1 credit a post) |
| 6 | [Email Finder (Prospeo)](skills/06-email-finder/SKILL.md) | Verified work emails | ColdIQ MCP (email waterfall) |
| 7 | [Phone Finder (FullEnrich)](skills/07-phone-finder/SKILL.md) | Mobile numbers | ColdIQ MCP (phone waterfall) |
| 8 | [Copywriter (Expandi)](skills/08-copywriter/SKILL.md) | A first DM based on a real detail | Nothing; Expandi skills optional |
| 9 | [Follow-up (Expandi)](skills/09-follow-up/SKILL.md) | The next messages, each with a new angle | Nothing; Expandi skills optional |
| 10 | [Multichannel (Expandi)](skills/10-multichannel/SKILL.md) | LinkedIn and email in the same sequence | Expandi (LinkedIn), Instantly through ColdIQ MCP (email) |
| 11 | [Campaign QA (Expandi)](skills/11-campaign-qa/SKILL.md) | Your campaign scored against a 20% reply rate | Nothing for preflight; Expandi results for the scorecard |
| 12 | [CRM Logger (folk)](skills/12-crm-logger/SKILL.md) | Every contact and reply in your CRM | folk MCP (not on ColdIQ); CSV without it |

Each bot is one `SKILL.md` (2-3 KB): Runs on, What you ask for first, How you work (exact tool calls), What you return, Next bot, Rules.

## What works today, and what needs another tool

Honest status on Dec 6, 2026. The ColdIQ MCP column was run on one small real case per bot ([docs/real-run-2026-12-06-mcp.md](docs/real-run-2026-12-06-mcp.md), 8.3 credits in total). The public-data column was tested on Dec 4 ([docs/real-run-2026-12-04.md](docs/real-run-2026-12-04.md)). Every call and its status: [VERIFY.md](VERIFY.md).

| Bot | Through the ColdIQ MCP (tested Dec 6) | Without it (public data) | Still needs |
|---|---|---|---|
| 01 Ad Radar | Works: ads with dates, targeting, impressions (0.21 credits per ad) | Named companies only, by hand | Read the dates: no "running now" filter |
| 02 Hiring Radar | Works: companies hiring SDRs, job URL and date (about 3.7 credits per company) | Named companies only, job boards | |
| 03 Local Finder | Works: places, rating, staff names (3.13 per place; Google Maps 0.08) | Not useful | Paid step for owner contacts |
| 04 Profiler | Works: people, profile, recent posts (under 1 credit per person) | Works, slower | folk MCP to skip existing contacts (optional) |
| 05 Engagers | Works: 46 commenters and 92 reactions with headline and comment text (about 1 credit a post; the dedicated tool is ~35) | Partial: some comments, no titles | Drop staff of the sender and the study partner |
| 06 Email Finder | Works: found and verified (0.7 credits to verify; paid finders 3.5-35) | Nothing (no guessing) | |
| 07 Phone Finder | Works: tiered. One of two people had a mobile in ColdIQ data (free); the other had none from 6 providers at a 35-credit cap, nothing charged | Nothing | Hit rate varies by person; paid tiers 3-35 credits per number found |
| 08 Copywriter | Not needed | Works | Expandi skills optional |
| 09 Follow-up | Not needed | Works | Expandi skills optional |
| 10 Multichannel | Instantly endpoint exists (free), never called | Drafts only | Expandi for the LinkedIn steps, a verified email |
| 11 Campaign QA | Not needed | Preflight works | Expandi (or pasted counts) for the scorecard |
| 12 CRM Logger | Dedup play verified (free). No folk on the ColdIQ MCP; HubSpot and Attio endpoints exist | Table and CSV | folk MCP to write: written from folk's docs, not run (not connected) |

Prices are the MCP's own figures. The test account has ColdIQ Unlimited, so people, email and phone answers from ColdIQ data cost 0 there; without it, ColdIQ data costs about 0.15 credits per person and paid sources their listed price.

## Cost guardrails

Every bot that calls the MCP follows the same rules (in each SKILL.md):

- Above 10 rows or 25 credits, it shows the row count, source and estimated credits, and waits for your yes.
- It gets the free estimate first (`estimate_only` or `dry_run`) and passes the approved amount as `max_credits`. The MCP itself refuses calls of 25+ credits without it.
- It reads an endpoint's parameters with `get_endpoint_details` before a `call_endpoint`. No guessed parameters.
- It never invents a fact, email, number or signal. Missing is reported as missing.

## Human approval gate

No bot sends, posts, connects, calls or texts. Copywriter, Follow-up and Multichannel write drafts with `approval.status: pending`. You edit, approve and send from your own LinkedIn tool or inbox. Email and Phone Finder only run for people you approved for that channel. Multichannel loads leads into paused campaigns only. CRM Logger writes only after you approve the records.

## How a prospect moves through the team

```mermaid
flowchart LR
    subgraph Find
        A1[1 Ad Radar<br/>ads running now]
        A2[2 Hiring Radar<br/>SDR and growth hires]
        A3[3 Local Finder<br/>local businesses]
        A5[5 Engagers<br/>likers and commenters]
    end
    A1 -->|accounts| P[4 Profiler<br/>right people, score]
    A2 -->|accounts| P
    A3 -->|accounts| P
    A5 -->|people| P
    P -->|profiled| E[6 Email Finder<br/>verified email]
    P -->|best prospects| PH[7 Phone Finder<br/>numbers]
    E --> C[8 Copywriter<br/>warm actions, first DM]
    PH --> C
    C --> H{{Human approval}}
    H -->|approved| F[9 Follow-up<br/>2+ follow-ups, new angles]
    F -->|no reply| M[10 Multichannel<br/>email, phone flag]
    F -->|reply| R[Human takes over]
    M --> Q[11 Campaign QA<br/>scorecard vs targets]
    Q -.->|diagnosis| P
    Q -.->|diagnosis| C
    QP[11 QA preflight] -.->|checks drafts| H
    L[12 CRM Logger<br/>contacts, replies, next step]
    P -.-> L
    C -.-> L
    F -.-> L
    M -.-> L
    Q -.-> L
```

- Bots 1, 2, 3 and 5 find accounts or people. Use the ones that fit your offer.
- Bots 6 and 7 are optional. Phone is for a short list only.
- Campaign QA runs twice: preflight on drafts, scorecard after sending.
- One YAML record per prospect passes from bot to bot: [docs/handoff-schema.md](docs/handoff-schema.md). Each bot writes only its own block.

## Key principles (from the post)

- Reach out on a trigger, like a job change (+21.5%).
- Open with a finding from your own data (+27.1%).
- Like and comment before you connect (+30.2% acceptance).
- Personalize with one real detail (+54.7% replies).
- Keep your messages under 150 characters (+22% replies).
- Ask one easy question, and skip the calendar link.
- Follow up at least twice (+42% replies).
- Bring a new angle every time, never "just checking in".
- Add email when LinkedIn goes quiet (+13.8% replies).
- Bigger accounts get better reply rates (no number in the post, none added here).

All numbers live in [docs/benchmarks.md](docs/benchmarks.md), sourced from Expandi's study.

## Data and GDPR

- Bots 01-07 process personal data (names, roles, work emails, phone numbers). Under the GDPR you are the controller: have a lawful basis (usually legitimate interest, documented), collect only what you will use, and tell people where you got their data when you first contact them.
- Honor every opt-out at once. Campaign QA and CRM Logger stop all outreach to anyone who says no.
- Phone and SMS rules differ by country, and many countries restrict cold calls to mobiles. Check before calling. Not legal advice.
- Data flows through the ColdIQ MCP and its providers under your ColdIQ account. This repo stores nothing: `.gitignore` blocks `prospects/`, `data/` and `*.csv`. Never commit real prospect data.
- Delete lists you no longer use. Do not keep personal data longer than the campaign needs.

## Repo layout

```
.grok-plugin/ .claude-plugin/ .cursor-plugin/   plugin manifests
.mcp.json                                       ColdIQ MCP
install.sh, install/                            Claude Code, Cursor, Codex install
skills/NN-name/SKILL.md                         the 12 bots, one file each
grok-bot/                                       one-paste import for Grok Bot
docs/handoff-schema.md                          the record bots pass on
docs/benchmarks.md                              Expandi numbers, sourced
docs/expandi-skills.md                          Expandi skills, by link
docs/examples/NN-name.md                        fictional example per bot
docs/playbooks/NN-name.md                       longer method notes per bot
docs/real-run-2026-12-04.md                     public-data test, anonymized
docs/real-run-2026-12-06-mcp.md                 ColdIQ MCP test, anonymized
VERIFY.md                                       every MCP call, verified or not
post/                                           the post, drafts, first comment
```

## Credits

- Stats: Expandi's study of 100,000+ LinkedIn conversations. Expandi skills are linked, not copied.
- Install layout and MCP pattern adapted from ColdIQ's `hiring-5-agents` (MIT).
- Built by ColdIQ. License: MIT, see [LICENSE](LICENSE).
