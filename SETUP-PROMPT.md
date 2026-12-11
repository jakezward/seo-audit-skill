# Setup prompt

## Claude app (web or desktop)

1. Open **Plugins** in the sidebar (or claude.ai/plugins), click **Add**, then **Upload plugin**, and choose `onsite-seo-skills.zip`. All 18 skills install at once.
   - Older layout? Go to Customize > Skills, click +, then Upload a skill, and upload the zips in the `one-by-one` folder (start with `seo-setup.zip`).
2. Open a new chat and paste:

```
Use the seo-setup skill to set up SEO for mysite.com. Ask me only what you can't find yourself, check which data you can reach, then tell me the 3 skills I should run first and why.
```

## Claude Code

Paste this into Claude Code:

```
Install the SEO skill pack from ~/Downloads/onsite-seo-skills.zip: unzip it into a temporary folder, copy every folder inside its skills/ folder into ~/.claude/skills/ (create it if it's missing, and ask before replacing a skill I already have), then list the skills you installed. Then use the seo-setup skill to set up SEO for mysite.com and tell me the 3 skills I should run first and why.
```

If the skills don't show up straight away, restart Claude Code and paste the second sentence again.

## For the best results

Every skill works with your own exports, or with no data at all. They go deepest with your Search Console, GA4 and Bing data in one place: connect Onsite to Claude or ChatGPT with MCP at https://onsite.so/mcp
