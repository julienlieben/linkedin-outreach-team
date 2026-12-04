# LinkedIn Outreach Team: 12 Grok Bots

Twelve specialized Grok Bots that run a LinkedIn outreach pipeline together, from finding the right accounts to logging every reply in your CRM. Each bot owns one job and hands the prospect to the next one. A human approves every message before it goes out.

Built by ColdIQ. The Expandi stats come from Expandi's study of 100,000+ LinkedIn conversations. This repo is the free download behind Julien Lieben's LinkedIn post of Dec 3, 2026 ("Grok Bot just changed LinkedIn outreach forever"). The text of that post is in [post/published-2026-12-03.md](post/published-2026-12-03.md).

## The 12 operators

Same order and names as in the post. The tool in brackets is the data source or product each bot is designed around. The bots do not connect to those tools by themselves (see "What this repo does not do").

| # | Bot | Built around | Job |
|---|---|---|---|
| 1 | [Ad Radar](bots/01-ad-radar/bot.md) | Adyntel | Companies running ads right now on LinkedIn |
| 2 | [Hiring Radar](bots/02-hiring-radar/bot.md) | PredictLeads | Companies hiring SDRs or growth roles |
| 3 | [Local Finder](bots/03-local-finder/bot.md) | Openmart | Shops, clinics and agencies by city |
| 4 | [Profiler](bots/04-profiler/bot.md) | ColdIQ x folk | The right people at every account |
| 5 | [Engagers](bots/05-engagers/bot.md) | ColdIQ | People who like and comment on posts in your niche |
| 6 | [Email Finder](bots/06-email-finder/bot.md) | Prospeo | Verified work emails |
| 7 | [Phone Finder](bots/07-phone-finder/bot.md) | FullEnrich | Mobile numbers |
| 8 | [Copywriter](bots/08-copywriter/bot.md) | Expandi | A first DM based on a real detail (and the warm actions before it) |
| 9 | [Follow-up](bots/09-follow-up/bot.md) | Expandi | The next messages, each with a new angle |
| 10 | [Multichannel](bots/10-multichannel/bot.md) | Expandi | LinkedIn and email in the same sequence |
| 11 | [Campaign QA](bots/11-campaign-qa/bot.md) | Expandi | Your campaign scored against a 20% reply rate |
| 12 | [CRM Logger](bots/12-crm-logger/bot.md) | folk | Every contact and reply in your CRM |

## What works today, and what needs a connected tool

Tested on real companies on Dec 4, 2026, read-only and send-nothing. Full anonymized run: [examples/real-run-2026-12-04.md](examples/real-run-2026-12-04.md).

These are templates. They are not wired to any tool. "Out of the box" means the bot did its job on public pages with web search and web fetch only.

| # | Bot | Out of the box (public data) | Needs a connector for | Verdict in the test |
|---|---|---|---|---|
| 1 | Ad Radar | Yes, for a named list of companies, via the public LinkedIn Ad Library | Finding new advertisers at scale (Adyntel) | ok |
| 2 | Hiring Radar | Yes, for a named list, via careers pages and public job boards | Finding new companies at scale (PredictLeads) | good |
| 3 | Local Finder | No reliable public substitute | Local business lists (Openmart) | not used (B2B ICP) |
| 4 | Profiler | Yes, from team pages, company posts, events, press | Bigger lists and fresher people data | ok |
| 5 | Engagers | Barely: public post pages show few comments and no titles | Engagement exports with titles (ColdIQ or similar) | weak |
| 6 | Email Finder | No. It never guesses an address | Verified emails (Prospeo or another finder) | needs tool |
| 7 | Phone Finder | No | Phone numbers (FullEnrich) | needs tool |
| 8 | Copywriter | Yes | Nothing | good |
| 9 | Follow-up | Yes | Nothing | good |
| 10 | Multichannel | Writes the email only when a verified address exists | A verified email (from bot 6) | blocked without bot 6 |
| 11 | Campaign QA | Preflight yes. Scorecard needs results | Campaign results (Expandi or your tool) | good (preflight) |
| 12 | CRM Logger | Yes, as a table and CSV you import | Writing into the CRM (folk) | ok |

In short: bots 2, 4, 8, 9, 11 and 12 are useful today with public data. Bots 1 and 5 are partly useful. Bots 3, 6, 7 and 10 need a connected tool to do anything real.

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

All numbers live in one place: [shared/benchmarks.md](shared/benchmarks.md). Nothing else in this repo is presented as a performance stat.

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

- Bots 1, 2, 3 and 5 find accounts or people. Use one or several, depending on your offer.
- Bots 6 and 7 are optional enrichment. Phone is only for a short list of the best prospects.
- Campaign QA appears twice on purpose: it checks drafts before the human approves them (preflight) and scores the campaign afterwards (scorecard).
- CRM Logger runs alongside the whole pipeline (dotted lines) and writes down what happened.

## How bots hand off a prospect

Bots do not talk to each other through hidden channels. They pass one record, a short YAML block, defined in [shared/handoff-schema.md](shared/handoff-schema.md).

- Each bot reads the whole record and writes only its own block.
- Each bot ends its message with `Handoff to <next bot>:` followed by the record.
- The `stage` field says where the prospect is.
- If a bot is missing something, it sends the record back with a note, instead of guessing.

You can run the handoff by pasting the record from one bot into the next, or by keeping the records in a file, a spreadsheet or a CRM note.

## Human approval gate

No bot sends, calls or texts anyone. The Copywriter, Follow-up and Multichannel bots produce drafts with `approval.status: pending`. A human reviews each one, edits if needed, and sets `approved` before anything goes out, from the human's own LinkedIn tool or inbox. The Campaign QA bot checks drafts but does not approve them. Email Finder and Phone Finder only work on prospects a human approved for that channel. CRM Logger writes to a CRM only after the human approves the records.

Keep it that way. It protects your account, your brand and the people you contact.

## Install

### As Grok Bot bots

The ready-to-paste version is in [grok-bot/](grok-bot/IMPORT.md): one short prompt per bot, sized for a profile description, plus the steps. Short version:

1. In Grok Bot, create one bot per operator, in order. Use the names above.
2. Paste the short prompt from `grok-bot/prompts/<NN-name>.md` into the bot's profile description.
3. For the full behavior, also paste the "System instructions" from `bots/<NN-name>/bot.md`, and add each `skills/*/SKILL.md` as a skill (or paste it into the bot's instructions if skills are not available in your setup).
4. Keep the names so the `Handoff to ...` lines make sense.

### As Claude Code agents or skills

- Copy each `bots/<NN-name>/bot.md` to `.claude/agents/` (the front matter already has `name` and `description`).
- Copy each skill folder from `bots/<NN-name>/skills/` into `.claude/skills/`. Each `SKILL.md` follows the Agent Skills format: front matter with `name` and `description`, then instructions.

### In Cursor or any other agent tool

Paste the system instructions into an agent or project rule, and the skills into your skills folder or as additional rules. The files are plain Markdown.

### Optional: Expandi skills

Expandi publishes its own agent skills. This repo links to them and explains how to install them, and does not copy them. See [shared/expandi-skills.md](shared/expandi-skills.md).

## Using it, step by step

1. Pick your source. Ad Radar, Hiring Radar, Local Finder or Engagers: tell the bot your offer and ICP, and paste or connect data. Get accounts or people with a dated signal.
2. Give them to the Profiler. Get scored prospect records.
3. Decide, per prospect, which channels you allow (`approval_channels`). Then Email Finder, and Phone Finder for the best prospects, if you have those tools connected.
4. Give the records to the Copywriter. Do the warm actions, review the drafts, edit and approve.
5. Send the approved first message from your own tool. Give the sent records to Follow-up. Approve each follow-up.
6. If there is no reply, Multichannel drafts the email. Approve it.
7. Give your results to Campaign QA. Fix the one lever it points at, then run the next batch.
8. Give everything to CRM Logger. Approve the records, then paste or import them into your CRM.

## What this repo does not do

- It does not connect to LinkedIn, Expandi, ColdIQ, folk, Adyntel, PredictLeads, Openmart, Prospeo, FullEnrich or any email service. The bots draft and plan. If you connect a tool to your Grok Bot, the bot can use it. If not, you paste the data in. You or your tools act.
- It does not guarantee results. The stats are lifts reported in Expandi's study of 100,000+ LinkedIn conversations. Your results depend on your audience, offer and account.
- It does not give legal advice. Check the rules on outreach, email, calls and texts in the countries you contact.
- Volume ranges in Campaign QA (`linkedin-safe-limits`) are conservative guidance, not Expandi statistics and not official LinkedIn numbers. LinkedIn changes its limits.

## Repo layout

```
linkedin-outreach-team/
├── README.md
├── LICENSE
├── POST-CONTEXT.md             brief for the post and its design (French)
├── shared/
│   ├── handoff-schema.md
│   ├── benchmarks.md
│   └── expandi-skills.md
├── examples/                   real-run-2026-12-04.md (anonymized real test)
├── post/                       published post, drafts, DM for commenters
├── grok-bot/                   short prompts and import steps for Grok Bot
└── bots/
    ├── 01-ad-radar/            bot.md, examples.md, skills/
    ├── 02-hiring-radar/
    ├── 03-local-finder/
    ├── 04-profiler/
    ├── 05-engagers/
    ├── 06-email-finder/
    ├── 07-phone-finder/
    ├── 08-copywriter/
    ├── 09-follow-up/
    ├── 10-multichannel/
    ├── 11-campaign-qa/
    └── 12-crm-logger/
```

Every `bots/*/examples.md` uses a fictional prospect and fictional demo data. `examples/real-run-2026-12-04.md` is a real run with people and companies replaced by placeholders.

## Credits

- Stats: Expandi's study of 100,000+ LinkedIn conversations.
- Built by ColdIQ.
- License: MIT. See [LICENSE](LICENSE).
