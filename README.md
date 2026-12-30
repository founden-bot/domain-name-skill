# Findadomain.name for AI assistants

Ask an assistant for a startup, app or package name and it suggests domains that were registered years ago. This plugin makes it check every name live at the registries first, so the names it shows can still be registered.

It works in Claude Code, Claude Cowork, Gemini CLI, Cursor, Codex and any assistant that reads `SKILL.md` or connects to a remote MCP server. It is free, with no account and no key.

## What you can ask

- "Find a name for a tool that spots flaky tests, with a free .dev or .com"
- "Which of these ten names can I still register?"
- "What does a .ai domain cost to renew, and where is it cheapest?"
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
| MCP server `findadomain` | Seven tools: name ideas, availability of a list, one name across endings, registrar prices, US trademarks, company registers, and all of them in one call |
| `scripts/check-brand-readiness.sh` | The combined check from a terminal: `./scripts/check-brand-readiness.sh sunwick.com` |

Domains are looked up at the registries, trademarks at the USPTO, companies in the registers of Texas, New York, Pennsylvania, Colorado, Oregon, Connecticut and the UK.

## What it sends, and to whom

The names and ideas you ask about go to findadomain.name, which looks them up and answers. Nothing else is read or sent: no files, no code, no account details. Privacy policy: https://findadomain.name/legal/privacy

It does not buy or reserve a domain. Register links open Findadomain.name, which earns a commission on some of them. The price stays the same for you.

## On the web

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
