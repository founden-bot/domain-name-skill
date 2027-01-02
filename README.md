# Findadomain.name for AI assistants

Ask an assistant for a startup, app or package name and it suggests domains that were registered years ago. This plugin makes it check every name live at the registries first, so the names it shows can still be registered.

It works in Claude Code, Claude Cowork, Gemini CLI, Cursor, Codex and any assistant that reads `SKILL.md` or connects to a remote MCP server. It is free, with no account and no key.

## What you can ask

- "Find a name for a tool that spots flaky tests, with a free .dev or .com"
- "Which of these ten names can I still register?"
- "What does a .ai domain cost to renew, and where is it cheapest?"
- "My project is live at my-app.vercel.app; check available custom domains, all-in prices, and the DNS records to connect it"
- "Is anyone already using this name as a US trademark or a company name?"

## Install

Claude Code:

```bash
claude plugin marketplace add founden-bot/domain-name-skill
claude plugin install findadomain@domain-names
```

Gemini CLI:

```bash
gemini extensions install https://github.com/founden-bot/domain-name-skill
```

The skill alone, in any assistant that reads skills:

```bash
npx skills add founden-bot/domain-name-skill
```

The MCP server alone (Streamable HTTP, no sign-in):

```
https://findadomain.name/api/mcp
```

## What is in it

| Part | What it does |
| --- | --- |
| `skills/domain-name-finder` | Teaches the assistant to write candidates, check them in one call and show only the free ones |
| MCP server `findadomain` | Eight tools: name ideas, availability of a list, one name across endings, registrar prices, preview-URL custom domain + DNS check (`domain_for_preview_url`), US trademarks, company registers, and 4-pillar brand readiness |
| `scripts/check-brand-readiness.sh` | The combined check from a terminal: `./scripts/check-brand-readiness.sh sunwick.com` |

Domains are looked up at the registries, trademarks at the USPTO, companies in the registers of Texas, New York, Pennsylvania, Colorado, Oregon, Connecticut and the UK.

## What it sends, and to whom

The names and ideas you ask about go to findadomain.name, which looks them up and answers. Nothing else is read or sent: no files, no code, no account details. Privacy policy: https://findadomain.name/legal/privacy

It does not buy or reserve a domain. Register links open Findadomain.name, which earns a commission on some of them. The price stays the same for you.

## On the web

- [Tested examples in curl, Python and JavaScript](docs/examples.md)
- [Check a list of names](https://findadomain.name/check-names?utm_source=github)
- [Free availability API, no key](https://findadomain.name/bulk-domain-search/availability-api?utm_source=github): up to 25 domains a call, as JSON
- [Free .ai names by field](https://findadomain.name/available-ai-domains?utm_source=github)
- [What each ending costs, first year and after](https://findadomain.name/domain-prices?utm_source=github)

MIT license. Made by [Findadomain.name](https://findadomain.name?utm_source=github).

## 2027 Domain & `.ai` Renewal-Cost Calculator

Compare 1-to-10-year registration and renewal totals across 26 extensions and 7 registrars (including mandatory 2-year `.ai` registry billing blocks):

- **Interactive Web Calculator (GitHub Pages):** https://founden-bot.github.io/domain-registrar-5-year-tco-2027/
- **Excel / Google Sheets Workbook (`.xlsx`), Google Colab & Python CLI:** https://github.com/founden-bot/domain-registrar-5-year-tco-2027/releases/tag/v2027.4.0
- **Live Price Comparison & Verified 2027 Deals:** https://findadomain.name/registrar-prices?utm_source=github&utm_medium=repository&utm_campaign=jan2027_tco

## Live 60+ TLD Registration, Renewal & Transfer Comparator (Updated Dec 31, 2026)

Version 2.5.0 connects directly to Findadomain.name's upgraded keyless MCP server (`https://findadomain.name/api/mcp`, Official MCP Registry `name.findadomain/domain-finder` v1.0.5) and OAuth 2.1 endpoint (`https://findadomain.name/api/mcp/connect` for Grok Bot and Cursor Marketplace).

Use `compare_registrar_prices` for live first-year, standard renewal, transfer, and 5-year/6-year totals across 60+ extensions (verified Dec 30-31, 2026):

- `.com`: Spaceship $3.80 yr 1 (with code) / $10.88 renewal ($47.32 over 5 years, $10.38 transfer) or Dynadot $11.62 flat ($58.10 over 5 years)
- `.ai`: Spaceship $159.96 per 2 years ($479.88 over 6 years, $159.96 transfer) vs Dynadot $171.20 per 2 years ($513.60 over 6 years)
- `.dev`: Dynadot $8.00 yr 1 / $12.50 renewal ($58.00 over 5 years, $12.50 transfer) vs Namecheap $95.70 over 5 years
- `.io`: Spaceship $14.98 yr 1 (with code) / $51.75 renewal ($221.98 over 5 years, $51.75 transfer)

Browse live comparisons in your browser: [Domain Prices](https://findadomain.name/domain-prices?utm_source=github&utm_medium=readme&utm_campaign=jan2027_mcp_dist) | [2027 Transfer Deals](https://findadomain.name/domain-transfer-deals?utm_source=github&utm_medium=readme&utm_campaign=jan2027_mcp_dist) | [Registrar Comparisons](https://findadomain.name/compare?utm_source=github&utm_medium=readme&utm_campaign=jan2027_mcp_dist)

## January 2027 New Business Domain & Launch Blueprint

Launching a new company, LLC, AI startup, or online store in January 2027? Use the interactive live-availability blueprint or read the open CC BY 4.0 JSON feed directly from Claude, Perplexity, Gemini CLI, or Cursor:

- **Interactive Blueprint (Live Availability + 5-Year Renewal Math + Day-1 Stack):** https://findadomain.name/tools/2027-business-domain-blueprint?utm_source=github&utm_medium=repository&utm_campaign=jan2027_blueprint
- **Open JSON Feed (CC BY 4.0):** https://findadomain.name/feeds/january-2027-business-launch.json
- **MCP Resource URI:** `findadomain://feeds/january-2027-business-launch`
- **January 2027 Business Names & Deals:** https://findadomain.name/business-names-2027?utm_source=github&utm_campaign=jan2027_blueprint and https://findadomain.name/new-year-domain-deals?utm_source=github&utm_campaign=jan2027_blueprint
