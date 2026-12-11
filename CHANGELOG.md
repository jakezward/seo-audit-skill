# Changelog

## 11 December 2026

**seo-audit gives you four linked files**
- Report (slides), spreadsheet, audit doc and fix prompt land in one folder and use the same job numbers (J01, J02...).
- The report's cover and a new "Your files" slide link to the other files; each finding links to its job in the spreadsheet. The spreadsheet's Start here tab links back to the report, doc and prompt. The doc opens with links to the rest. All links are plain file names, so the folder works offline or on any host.
- New audit doc: a designed, interactive page. It has the findings explained for anyone, a fix list you can filter and tick off, and a card per job with steps and links. It ends with one prompt for Claude Code, Cursor or Codex that fixes every job in order and points the agent at the exact spreadsheet rows (`scripts/fix_prompt.py`, `scripts/build_doc.py`).
- New spreadsheet (`scripts/build_workbook.py`): Start here, Jobs, Job URLs, All URLs, Page checks, Checks, Search data, Not checked, How we checked.
- Whole-site crawl (`scripts/crawl.py`, Python standard library) instead of samples.
- Findings merged into developer jobs with steps and "done when", sorted revenue first, with an 11-point check before handing over.

**Neutral report look**
- White slides with one orange accent (#FF4F30), the audited site's name in the header, no company logos.
- The audited site's logo in the header, cover, doc and spreadsheet (`scripts/get_logo.py`: Google's favicon service first, checked, with fallbacks).
- Closing slide with a divider: Onsite for running the next audit on real Google data, Known for done-for-you. A small Onsite line on content slides, matched to each slide's topic.

**Repo**
- `examples/example.com/`: an example report for a made-up site.
- `tools/build-zips.sh` builds the plugin zip and per-skill zips into `dist/`.
