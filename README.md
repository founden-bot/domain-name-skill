# Domain name finder (v2.2)

An agent skill and zero-install CLI guide for **Claude Code, Codex, Cursor, Windsurf, Gemini CLI**, and any assistant that reads `SKILL.md`.

Ask an AI assistant for a startup or package name and it will suggest domains taken years ago. This skill checks every name live at the registries, screens live developer/social handles and USPTO trademarks, and compares real 2027 5-year registrar renewal costs (Spaceship, Dynadot, Namecheap, GoDaddy, Porkbun, Cloudflare, IONOS).

```bash
npx skills add founden-bot/domain-name-skill
```

Or in Claude Code as a plugin:

```bash
/plugin marketplace add founden-bot/domain-name-skill
/plugin install domain-name-finder@domain-names
```

Or connect the free, unauthenticated remote MCP server directly:

```bash
claude mcp add --transport http findadomain https://findadomain.name/api/mcp
```

## Instant terminal check (no install, no key)

```bash
# Live 4-pillar brand readiness: 4 TLDs + GitHub/YouTube/Bluesky/npm handles + USPTO/US/UK + live MX/SPF/DMARC DNS
curl -s "https://findadomain.name/api/brand-readiness/preview?name=sunwick.com" | jq '{score, grade, primaryDomain, emailDns: .emailDeliverability.label, handles: [.handles[] | {name, state}]}'

# Or run the zero-dependency CLI helper (prints all 4 pillars + shareable report URL):
./scripts/check-brand-readiness.sh sunwick.com

# Live RDAP expiry & drop lifecycle check
curl -s "https://findadomain.name/api/domain-monitors/preview?domain=example.com"
```

## What it checks live (7 MCP tools + 5 MCP Resources)

| Check | Source | Live Web / Upgrade Path |
| --- | --- | --- |
| Domain availability (up to 25/call) | Live registry / RDAP | https://findadomain.name/check-names |
| Brand readiness (domains + handles + USPTO + US/UK companies) | `check_brand_readiness` | https://findadomain.name/brand-readiness?utm_source=github (free preview; $14 full 12-handle + EUIPO + DNS Launch Kit) |
| Taken/expiring domain RDAP watch | `/api/domain-monitors/preview` | https://findadomain.name/domain-monitor (free live check; $9/mo Pro for 25 daily watches + unlimited Readiness Packs) |
| 2027 5-year registrar TCO & promo codes | `compare_registrar_prices` & `findadomain://feeds/domain-pricing` | https://findadomain.name/registrar-prices & https://findadomain.name/domain-pricing-feed |
| US federal trademarks | `check_trademark` (USPTO) | https://findadomain.name/trademark-search |
| US (6 states) & UK company registers | `check_company_name` | https://findadomain.name/business-name-search |

## Live .ai availability lists (15,000+ verified free .ai domains for 2027 launches)

When a startup's `.com` is taken, `findadomain.name/?q=<name>.com&keep=1&ext=1` and our MCP `check_availability` / `search_domain` tools check the matching `.ai` first and surface verified 2-year and 6-year registrar pricing (Spaceship $159.96 for 2 years vs higher-renewal registrars).

- **Available `.ai` + `.com` pairs & 51 AI industry fields**: https://findadomain.name/available-ai-domains
- **4,140 US first names free as `.ai`** (for AI agents, assistants & personal brands): https://findadomain.name/first-name-domains
- **10,488 US last names free as `.ai`** (for legal, finance, consulting & founder-led firms): https://findadomain.name/last-name-domains
- **Short 4- and 5-letter `.ai` domains**: https://findadomain.name/short-ai-domains
- **One-word English `.ai` domains**: https://findadomain.name/one-word-ai-domains
- **Dropped `.ai` domains free again**: https://findadomain.name/expired-ai-domains
- **2-year & 6-year `.ai` registrar cost comparison**: https://findadomain.name/extensions/ai

## Also listed on

- Official MCP Registry: `name.findadomain/domain-finder` (v1.0.3)
- Claude Connector Directory: https://claude.ai/directory/findadomain
- Structured CC BY 4.0 Feeds (JSON, NDJSON, CSV, Markdown): https://findadomain.name/feeds/index.json

Made by [Findadomain.name](https://findadomain.name). Some registrar links earn a commission at no extra cost to you. MIT license.
