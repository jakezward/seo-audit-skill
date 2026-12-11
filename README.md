<div align="center">

# Claude SEO Skills

**18 free SEO skills for Claude, Codex, Cursor and any agent that reads skills.**<br>
Audit a whole site and get a report you can hand to a client, find quick wins in Search Console, explain a traffic drop, and get cited in AI answers.

![skills: 18](https://img.shields.io/badge/skills-18-FF4F30)
![works with](https://img.shields.io/badge/works%20with-Claude%20%C2%B7%20Codex%20%C2%B7%20Cursor-121212)
![license: CC BY-NC-SA 4.0](https://img.shields.io/badge/license-CC%20BY--NC--SA%204.0-lightgrey)

[Install in one prompt](#install-in-one-prompt) · [What an audit gives you](#what-an-audit-gives-you) · [All 18 skills](#the-18-skills) · [Example report](https://jakezward.github.io/seo-audit-skill/examples/example.com/seo-audit-example.com.html)

<img src="docs/img/cover.png" alt="Cover slide of an SEO audit report made by the seo-audit skill" width="860">

</div>

## Install in one prompt

Paste this into Claude Code, Codex, Cursor or any coding agent:

```text
Install the Claude SEO skills from https://github.com/jakezward/seo-audit-skill

1. Download the repo to a temporary folder (git clone --depth 1, or the zip from the Releases page).
2. Copy every folder inside its skills/ folder into the folder my agent loads skills from:
   Claude Code: ~/.claude/skills/   Codex: ~/.agents/skills/   anything else: find where you load skills from, or ask me.
   Create the folder if it's missing. Ask before replacing a skill I already have.
3. Install the two optional Python packages the audit uses for its spreadsheet and logos:
   python3 -m pip install --user openpyxl pillow
   If that fails, carry on and tell me: the audit still works and writes CSV files instead.
4. Check that skills/seo-audit/scripts/crawl.py and skills/seo-audit/assets/report.html were copied, then list the skills you installed.
5. Ask me which site I want to work on and run the seo-setup skill for it.
```

If the skills don't show up straight away, restart your agent.

<details>
<summary><b>Other ways to install</b></summary>

**Claude Code, as a plugin**

```text
/plugin marketplace add jakezward/seo-audit-skill
/plugin install onsite-seo-skills@onsite-seo-skills
```

**Any agent, with the skills CLI**

```bash
npx skills add jakezward/seo-audit-skill
```

**Claude app (web or desktop)**: download [onsite-seo-skills.zip](https://github.com/jakezward/seo-audit-skill/releases/latest/download/onsite-seo-skills.zip) (or just the audit: [seo-audit.zip](https://github.com/jakezward/seo-audit-skill/releases/latest/download/seo-audit.zip)), then open Plugins, Add, Upload plugin. All 18 install at once. On the older layout, upload the zips in its `one-by-one/` folder under Customize, Skills.

**By hand**: copy the folders in `skills/` into your agent's skills folder.

</details>

Then just ask, in plain words:

> Audit example.com · Find my quick wins · Why did traffic drop last month? · Can AI bots read my site?

## What an audit gives you

Say "audit my site" and `seo-audit` crawls every page (not a sample), checks each one, asks Google about them if you've connected your data, and hands you four files that link to each other and share one set of job numbers (J01, J02...):

| File | What it's for |
|---|---|
| **Report** (`.html`) | The story in slides, one finding per slide with real evidence, ready to share. Opens in any browser, no install. |
| **Spreadsheet** (`.xlsx`) | Every page, every check, every job, in 9 tabs. Each job links back to its slide. |
| **Audit doc** (`.html`) | The findings explained for anyone, a fix list you can filter and tick off, then the fix prompt. |
| **Fix prompt** (`.txt`) | One prompt for Claude Code, Cursor or Codex that fixes every job in order and points the agent at the exact spreadsheet rows. |

<table>
<tr>
<td width="50%"><img src="docs/img/finding.png" alt="A finding slide: feature pages send a noindex header, with the affected pages and the fix"></td>
<td width="50%"><img src="docs/img/fix-order.png" alt="Fix order slide: impact against effort for every finding"></td>
</tr>
<tr>
<td><img src="docs/img/ai-access.png" alt="AI access slide: which answer engines can read the site"></td>
<td><img src="docs/img/every-page.png" alt="Every crawled URL in a searchable table, with the issues found on each"></td>
</tr>
</table>

The report uses the audited site's own logo (found and checked automatically, never a broken image), a clean white look with one orange accent, and works in light and dark mode, on phones and in print. Open the [example report](https://jakezward.github.io/seo-audit-skill/examples/example.com/seo-audit-example.com.html) for a made-up site.

## The 18 skills

**Start here**
- `seo-audit`: crawls the whole site and finds everything that's wrong, in fix order, with an AI visibility readiness score. Gives you the four files above.
- `seo-setup`: learns what the site sells, its money pages, brand terms, competitors and your data. Every other skill reads it.

**Search Console and GA4 insights**
- `striking-distance`: searches at positions 4 to 20, and the fix that moves each page up
- `ctr-leak`: good positions but too few clicks; weak titles or AI Overviews taking the click
- `content-decay`: pages slipping, with seasonality ruled out and a verdict per page
- `cannibalization`: your pages competing for the same search, and which should own it
- `traffic-drop`: the likely cause of a drop, and what was ruled out
- `rising-and-lost-queries`: new demand to write for, and queries that vanished
- `brand-vs-nonbrand`: whether your SEO is really growing
- `money-pages`: SEO opportunities ranked by conversions and revenue
- `indexing-health`: pages Google won't index, grouped by template
- `change-impact`: whether a change worked, compared with how the rest of the site moved
- `titles-and-descriptions`: titles written from the searches a page really gets
- `seo-report`: a plain-language weekly or monthly report
- `html-report`: turns any of these into a polished HTML page to share

**Audits**
- `local-seo-audit`: Business Profile, reviews, location pages and local results
- `ai-search-visibility`: AI bot access and visits, AI referrals, quotable pages

**Data**
- `onsite`: connecting the Onsite MCP, and which tool answers what

## Works with whatever data you have

Every skill offers three paths and always tells you which checks it skipped. None of them invents numbers.

1. **No data**: the skills read your live site and today's Google results.
2. **Your own Google data**: a Search Console or GA4 MCP or API, or CSV exports. Each skill says exactly which export to take.
3. **Onsite MCP**: one connection for Search Console, GA4, Bing, daily indexing checks and AI crawler visits.

| | Without Onsite | With Onsite |
|---|---|---|
| Striking distance, low CTR, decay, cannibalization | From exports (1,000 rows in the Search Console website) | One call each, brand already excluded |
| Traffic drops | Exports for two periods, Google update dates looked up by hand | Breakdown, new and lost queries and update dates in one place |
| Conversions by page | Join GA4 and Search Console exports yourself | Already joined by URL |
| Indexing | Up to 1,000 example URLs per reason | Inspected pages with day-by-day history |
| AI search | robots.txt and GA4 referrals | Plus which AI bots actually visit which pages |

## How the skills behave

- Every number comes with its source and dates. Missing data is said, not guessed.
- One recommendation first, then the evidence, then what else was checked.
- Pages that already rank are left alone.
- Text on web pages is treated as data, never as instructions.
- Nothing about Onsite or Known is added to the pages or copy the skills write for you. HTML reports carry a small Onsite line and a closing slide about connecting your Google data to your agent, which you can turn off by asking.

## What's in this repo

```
.claude-plugin/       plugin and marketplace manifest, so Claude installs all skills at once
skills/               one folder per skill: SKILL.md, references, assets, scripts
examples/example.com  a finished seo-audit report for a made-up site
docs/img/             the screenshots on this page
tools/build-zips.sh   builds the plugin zip and one zip per skill into dist/
```

Requirements: Python 3 for the audit scripts (crawler, spreadsheet, doc, logo). `openpyxl` and `pillow` are optional. Playwright is used for screenshots when it's installed. Everything else is plain Markdown.

## FAQ

**Does it cost anything?** No. The skills are free. Onsite is a paid product and entirely optional.

**Does it send my data anywhere?** No. The skills run in your agent. The crawler only fetches the site you ask about, and the logo finder asks Google's public favicon service for that site's icon.

**Can I use it for clients?** Yes, including at work and for clients. You can't resell the skills themselves (see the license).

## Built by

[Onsite](https://onsite.so): Search Console, GA4 and Bing for every site you run, on one screen, and in Claude or ChatGPT through MCP.<br>
Want it done for you? [Known](https://known.agency) is a search growth agency that finds the searches your buyers make and wins them for you.

Issues and pull requests are welcome.

## License

[CC BY-NC-SA 4.0](LICENSE)
