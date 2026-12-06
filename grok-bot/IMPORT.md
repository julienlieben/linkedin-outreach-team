# Load the 12 bots into Grok Bot (one paste per bot)

Do step 1 of the README first (connect the ColdIQ MCP). Then, for each bot:

1. Create a new Bot in Grok Bot. Name it as in the table (so "Next bot" lines match) and set the title.
2. Paste the whole `SKILL.md` of that bot as your first message to it, and ask it to remember it as its instructions. One file, one paste: nothing else to add.
3. Check the MCP is reachable from that bot: ask it "call `get_credit_balance` on the ColdIQ MCP" (free). If it cannot, the bot still works on its fallback and says so.

Start with 02, 04, 08, 09 and 11 (the minimal path in the README).

| # | Name | Title | Paste this file |
|---|---|---|---|
| 01 | Ad Radar | Companies running ads right now on LinkedIn | `skills/01-ad-radar/SKILL.md` |
| 02 | Hiring Radar | Companies hiring SDRs or growth roles | `skills/02-hiring-radar/SKILL.md` |
| 03 | Local Finder | Shops, clinics and agencies by city | `skills/03-local-finder/SKILL.md` |
| 04 | Profiler | The right people at every account | `skills/04-profiler/SKILL.md` |
| 05 | Engagers | People who like and comment on posts in your niche | `skills/05-engagers/SKILL.md` |
| 06 | Email Finder | Verified work emails | `skills/06-email-finder/SKILL.md` |
| 07 | Phone Finder | Mobile numbers | `skills/07-phone-finder/SKILL.md` |
| 08 | Copywriter | A first DM based on a real detail | `skills/08-copywriter/SKILL.md` |
| 09 | Follow-up | The next messages, each with a new angle | `skills/09-follow-up/SKILL.md` |
| 10 | Multichannel | LinkedIn and email in the same sequence | `skills/10-multichannel/SKILL.md` |
| 11 | Campaign QA | Your campaign scored against a 20% reply rate | `skills/11-campaign-qa/SKILL.md` |
| 12 | CRM Logger | Every contact and reply in your CRM | `skills/12-crm-logger/SKILL.md` |

`bots.json` has the same table as data, in case you script the setup. It is a plain data file, not an official Grok Bot import format.

## Honest limits

- No one-click Grok Bot template link is published for this team yet. If you share the 12 bots as templates after testing them, add the links here.
- The ColdIQ MCP calls in bots 01-07 were run on one small real case each on Dec 6, 2026 (8.3 credits in total). 05 Engagers uses HarvestAPI post comments and reactions (about 1 credit a post). 07 found a mobile for one of two people. See `../VERIFY.md` and `../docs/real-run-2026-12-06-mcp.md`.
- The Grok Bot must see the ColdIQ MCP: if `get_credit_balance` fails, connect it in that bot's chat first.
- folk is not on the ColdIQ MCP. 12 CRM Logger writes through the folk MCP (`https://mcp.folk.app/mcp`), whose tools are taken from folk's docs and not yet run from this repo, or HubSpot or Attio through the ColdIQ MCP. Without a CRM it returns a table and a CSV.
- Bots 05 and 12 are a little over 3 KB: still one paste each.
- Expandi skills (bots 08-11) are not included. Install them from Expandi if you want them (`../docs/expandi-skills.md`); the bots work without them.
- Test with the fictional examples in `../docs/examples/`. Never paste real prospect data into files you share.
