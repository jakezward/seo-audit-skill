# Example: seo-audit output

`example.com/` is the report the `seo-audit` skill makes, for a made-up site. [Open the live example](https://jakezward.github.io/seo-audit-skill/examples/example.com/seo-audit-example.com.html) (or download `seo-audit-example.com.html` and open it in a browser): arrow keys move between slides, and the buttons at the bottom switch to a grid, dark mode or full screen.

A real run puts four linked files in one folder, all with the same job numbers (J01, J02...):

| File | What it is |
|---|---|
| `seo-audit-<domain>.html` | The report: the story in slides. The cover and the "Your files" slide link to everything else. |
| `seo-audit-<domain>.xlsx` | The spreadsheet: every page, every check, every job, in 9 tabs. |
| `seo-audit-<domain>-doc.html` | The audit doc: the findings explained for anyone, a fix list you can tick off, then the fix prompt. |
| `fix-prompt-<domain>.txt` | The fix prompt for Claude Code, Cursor or Codex. It points at the exact spreadsheet rows for each job. |
| `seo-audit-<domain>.json` | The report data, so the next run can show what got fixed. |
