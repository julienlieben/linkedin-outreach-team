# Expandi skills (links and install steps only)

Expandi publishes a catalogue of agent skills at https://expandi.io/skills/.

This repo does not copy, include or redistribute any Expandi skill text. At the time of writing, no redistribution licence was visible on the catalogue pages. Each skill is downloaded from Expandi, through the form on its page. Everything in `skills/` and `docs/` is written by ColdIQ.

Always check the catalogue before you link or quote a title: names and slugs can change.

## How to install an Expandi skill

Download the skill from its Expandi page, then put the unzipped folder in the right place:

| Tool | Where it goes |
|---|---|
| Claude Code | `~/.claude/skills/` |
| Cursor | `.agents/skills/` in your project, or `~/.cursor/skills/` |
| GitHub Copilot | `.github/skills/` |
| Codex | `~/.agents/skills/` |

Expandi's advice: install only the skills for the job at hand, ideally 8 or fewer per role. Some agents read every skill description at startup with a limited budget. For this team, add Expandi skills per bot, not the whole catalogue.

Most Expandi skills work without an Expandi account (read-only). Skills that write (a campaign draft, a queued reply) need the Expandi MCP, and writes ask for approval. That fits this repo's human approval gate.

## Which Expandi skill goes with which bot (optional)

| Bot | Expandi skills to consider |
|---|---|
| Setup, all bots | [Set Up Expandi the Right Way](https://expandi.io/skills/expandi-start-here/) |
| 04 Profiler | [Turn Your Website Into a GTM Playbook](https://expandi.io/skills/linkedin-gtm-playbook/), [20 LinkedIn Targeting Ideas, Ranked](https://expandi.io/skills/campaign-idea-generator/), [Build the Exact Sales Navigator Search](https://expandi.io/skills/sales-navigator-targeting/) |
| 08 Copywriter | [The LinkedIn Copy Rules That Never Bend](https://expandi.io/skills/linkedin-copy-rules/), [Grade Your LinkedIn Copy 0-100](https://expandi.io/skills/linkedin-message-grader/), [Write a Sequence That Reads as Personal](https://expandi.io/skills/linkedin-sequence-writer/) (first message part) |
| 09 Follow-up | [Write a Sequence That Reads as Personal](https://expandi.io/skills/linkedin-sequence-writer/) (full arc) |
| 10 Multichannel | [Turn a Brief Into a Ready-to-Launch Draft](https://expandi.io/skills/campaign-architect/), [Load Any CSV Into Expandi, Safely](https://expandi.io/skills/csv-to-campaign/). There is no dedicated email-writer skill in the catalogue that I could confirm, so do not claim one. |
| 11 Campaign QA | [Grade Your LinkedIn Copy 0-100](https://expandi.io/skills/linkedin-message-grader/), [One Command, Full Campaign Health](https://expandi.io/skills/campaign-health-report/), [A Traffic Light for Every LinkedIn Seat](https://expandi.io/skills/account-safety-monitor/), [The LinkedIn Copy Rules That Never Bend](https://expandi.io/skills/linkedin-copy-rules/) as an audit |
| 12 CRM Logger | [Sort Every Unread Reply by Sentiment](https://expandi.io/skills/inbox-triage/), [Draft Replies You Approve Before Sending](https://expandi.io/skills/reply-copilot/) |
| 01 to 03, 05 to 07 | No Expandi skill. These bots use other data sources (Adyntel, PredictLeads, Openmart, ColdIQ, Prospeo, FullEnrich). |

## Verify before linking

The catalogue pages were checked in an earlier pass. Re-open https://expandi.io/skills/ before publishing any link in a post or a README that goes public.
