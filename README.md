# LinkedIn Outreach Team

Six specialized Grok Bots that run a LinkedIn outreach pipeline together. Each bot owns one job and hands the prospect to the next one. A human approves every message before it goes out.

Built by ColdIQ. Stats from Expandi's study of 100,000+ LinkedIn conversations.

## The team

| # | Bot | Job | Expandi stat it is built on |
|---|---|---|---|
| 1 | [Profiler](bots/01-profiler/bot.md) (ColdIQ x Expandi) | Defines the ICP, finds and scores people, flags triggers like job changes | Opener types: trigger +18.2%, social selling +19.3%, job change +21.5%, proprietary findings +27.1% |
| 2 | [Warm-up](bots/02-warm-up/bot.md) | Plans warm actions before connecting and keeps volume safe | Warm actions before connecting: +30.2% acceptance |
| 3 | [Copywriter](bots/03-copywriter/bot.md) | Writes the first LinkedIn DM | Under 150 characters: +22% replies. Personalized: +54.7% replies |
| 4 | [Follow-up](bots/04-follow-up/bot.md) | Plans and drafts follow-ups, each with a new angle | 2 or more follow-ups: +42% replies |
| 5 | [Multichannel Relay](bots/05-multichannel-relay/bot.md) | Moves to email when LinkedIn goes quiet and writes the email | Multichannel: +13.8% replies |
| 6 | [Campaign QA](bots/06-campaign-qa/bot.md) | Checks messages before sending, scores campaigns against targets | Targets: 20% reply, 7.5% positive reply, 33% acceptance |

All numbers live in one place: [shared/benchmarks.md](shared/benchmarks.md). Nothing else in this repo is presented as a performance stat.

## How a prospect moves through the team

```mermaid
flowchart LR
    A[1 Profiler<br/>ICP, signals, score] -->|record: profiled| B[2 Warm-up<br/>warm actions, safe limits]
    B -->|record: ready_to_connect| C[3 Copywriter<br/>first DM under 150 chars]
    C --> H{{Human approval}}
    H -->|approved| D[4 Follow-up<br/>2+ follow-ups, new angles]
    D -->|no reply| E[5 Multichannel Relay<br/>email]
    D -->|reply| R[Human takes over]
    E --> F[6 Campaign QA<br/>scorecard vs targets]
    F -.->|diagnosis| A
    F -.->|diagnosis| C
    Q[6 QA preflight] -.->|checks drafts| H
```

Campaign QA appears twice on purpose: it checks drafts before the human approves them (preflight), and it scores the campaign afterwards (scorecard).

## How bots hand off a prospect

Bots do not talk to each other through hidden channels. They pass one record, a short YAML block, defined in [shared/handoff-schema.md](shared/handoff-schema.md).

- Each bot reads the whole record and writes only its own block.
- Each bot ends its message with `Handoff to <next bot>:` followed by the record.
- The `stage` field says where the prospect is.
- If a bot is missing something, it sends the record back with a note, instead of guessing.

You can run the handoff by pasting the record from one bot into the next, or by keeping the records in a file, a spreadsheet or a CRM note.

## Human approval gate

No bot sends anything. The Copywriter, Follow-up and Relay bots produce drafts with `approval.status: pending`. A human reviews each one, edits if needed, and sets `approved` before anything goes out, from the human's own LinkedIn tool or inbox. The Campaign QA bot checks drafts but does not approve them.

Keep it that way. It protects your account, your brand and the people you contact.

## Install

### As Grok Bot bots

1. In Grok Bot, create a new bot for each of the six bots (start with Profiler).
2. Open `bots/<NN-name>/bot.md`. Copy the content under "System instructions" into the new bot's description or profile. Use the name and one-line role from the top of the file as the bot's name and title.
3. Add the bot's skills: for each folder in `bots/<NN-name>/skills/`, copy the `SKILL.md` content into a new skill for that bot, or paste it into the bot's instructions if skills are not available in your setup.
4. Repeat for the other five bots. Keep the names so the `Handoff to ...` lines make sense.
5. Share the six bots as templates if your Grok Bot plan supports sharing.

### As Claude Code agents or skills

- Copy each `bots/<NN-name>/bot.md` to `.claude/agents/` (the front matter already has `name` and `description`).
- Copy each skill folder from `bots/<NN-name>/skills/` into `.claude/skills/`. Each `SKILL.md` follows the Agent Skills format: front matter with `name` and `description`, then instructions.
- If you use a skills installer, you can point it at your fork of this repo.

### In Cursor or any other agent tool

Paste the system instructions into an agent or project rule, and the skills into your skills folder or as additional rules. The files are plain Markdown.

## Using it, step by step

1. Tell the Profiler who you sell to, what you offer, and paste candidates. Get scored records back.
2. Give the records to Warm-up. Do the warm actions yourself, or with your LinkedIn automation tool, and report back.
3. Give the ready records to the Copywriter. Review the drafts. Edit and approve.
4. Send the approved first message from your own tool. Give the sent records to Follow-up. Approve each follow-up.
5. If there is no reply, give the record to Multichannel Relay. Approve the email.
6. Give your results to Campaign QA. Fix the one lever it points at, then run the next batch.

## What this repo does not do

- It does not connect to LinkedIn, Expandi, ColdIQ or any email service. The bots draft and plan. You or your tools act.
- It does not guarantee results. The stats are lifts reported in Expandi's study of 100,000+ LinkedIn conversations. Your results depend on your audience, offer and account.
- It does not give legal advice. Check the rules on outreach and email in the countries you contact.
- Volume ranges in Warm-up are conservative guidance, not Expandi statistics and not official LinkedIn numbers. LinkedIn changes its limits.

## Repo layout

```
linkedin-outreach-team/
├── README.md
├── LICENSE
├── shared/
│   ├── handoff-schema.md
│   └── benchmarks.md
└── bots/
    ├── 01-profiler/            bot.md, examples.md, skills/
    ├── 02-warm-up/
    ├── 03-copywriter/
    ├── 04-follow-up/
    ├── 05-multichannel-relay/
    └── 06-campaign-qa/
```

Every `examples.md` uses a fictional prospect and fictional demo data.

## Credits

- Stats: Expandi's study of 100,000+ LinkedIn conversations.
- Built by ColdIQ.
- License: MIT. See [LICENSE](LICENSE).
