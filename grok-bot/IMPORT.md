# Import the 12 bots into Grok Bot

What is here:

- `prompts/NN-name.md`: one short prompt per bot (405 to 453 characters), meant for the bot's profile description.
- `ALL-PROMPTS.md`: the same 12 prompts in one file, to copy from.
- `bots.json`: the same data (name, title, built around, prompt) as JSON, in case you want to script the setup.
- Full instructions and skills for each bot stay in `../bots/NN-name/`.

## Honest limits

- I could not verify that Grok Bot has a native import format for a bot or a template, so there is no one-click import file. The steps below are copy and paste. `bots.json` is a plain data file, not an official Grok Bot import format.
- I could not verify the maximum length of the profile description field. The prompts are kept under 500 characters to be safe. If your field allows more, paste the "System instructions" from `bots/NN-name/bot.md` too.
- The bots do not come with connections to Adyntel, PredictLeads, Openmart, folk, Prospeo, FullEnrich, Expandi or ColdIQ. If you connect a tool to a bot, the bot can use it. If not, you paste the data in.

## What each bot can do before you connect anything

See the table "What works today, and what needs a connected tool" in the main README, and the real test in `../examples/real-run-2026-12-04.md`. Short version: Hiring Radar, Profiler, Copywriter, Follow-up, Campaign QA (preflight) and CRM Logger (table or CSV) are useful with public data only. Email Finder, Phone Finder and Local Finder need a connected tool. Multichannel needs a verified email.

Connectors seen in the Grok Bot plugin catalog on Dec 4, 2026 (not installed, not tested): FullEnrich and folk. Not found in the catalog: Adyntel, PredictLeads, Openmart, Prospeo, Expandi.

## Steps (about 2 minutes per bot)

1. Create a new bot in Grok Bot. Name it exactly as in the table below, so the "Handoff to ..." lines make sense.
2. Set the title to the "Title" column.
3. Paste the content of `prompts/NN-name.md` into the profile description.
4. Optional but better: paste the "System instructions" section of `bots/NN-name/bot.md` into the bot's instructions, and add each `bots/NN-name/skills/*/SKILL.md` as a skill (or paste them into the instructions if skills are not available).
5. Repeat for the 12 bots, in order. Start with Profiler and Copywriter if you want to test first.
6. Test with the fictional example in `bots/NN-name/examples.md`.

| # | Name | Title |
|---|---|---|
| 1 | Ad Radar | Companies running ads right now on LinkedIn |
| 2 | Hiring Radar | Companies hiring SDRs or growth roles |
| 3 | Local Finder | Shops, clinics and agencies by city |
| 4 | Profiler | The right people at every account |
| 5 | Engagers | People who like and comment on posts in your niche |
| 6 | Email Finder | Verified work emails |
| 7 | Phone Finder | Mobile numbers |
| 8 | Copywriter | A first DM based on a real detail |
| 9 | Follow-up | The next messages, each with a new angle |
| 10 | Multichannel | LinkedIn and email in the same sequence |
| 11 | Campaign QA | Your campaign scored against a 20% reply rate |
| 12 | CRM Logger | Every contact and reply in your CRM |

## Sharing

If Grok Bot lets you share a bot as a template, share the 12 bots after you tested them. I could not verify this feature, so check it in the app.

## Rules to keep

- A human approves every message before it is sent. No bot sends, calls or texts.
- Do not paste real prospect data into the example files. Examples are fictional.
