---
name: domain-name-finder
description: Finds names for a startup, product, package, app or shop whose domain can still be registered, and checks a list of names live at the registries. Use before suggesting any domain or business name, when someone asks whether a domain is free, or what a domain costs to register and renew.
license: MIT
---

# Domain name finder

Names that come to mind from memory are mostly registered already. Check every name live before showing it, and show only names that came back as available.

The checks run at `https://findadomain.name/api/mcp`, a public MCP server. No account and no key. If the tools below are connected (server `findadomain`), call them. If not and there is a shell, send the same call with curl:

```bash
curl -s https://findadomain.name/api/mcp \
  -A "findadomain-skill/2.6" \
  -H "Content-Type: application/json" \
  -H "Accept: application/json, text/event-stream" \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/call","params":{"name":"check_availability","arguments":{"domains":["first-idea.dev","second-idea.com"]}}}'
```

The answer to read is `result.content[0].text`. The same facts as JSON are in `result.structuredContent`.

The names in this file are samples. Never offer them.

## Which tool to use

| The person wants | Tool | Arguments |
| --- | --- | --- |
| Names for an idea, already checked | `find_domains` | `{"idea":"a CLI that finds flaky tests","tlds":["com","dev"]}` |
| To know which names of a list are free (up to 25) | `check_availability` | `{"domains":["a.com","b.ai"]}` |
| One name across endings, with prices | `search_domain` | `{"name":"sample","tlds":["com","ai","dev"]}` |
| What an ending costs, first year and after | `compare_registrar_prices` | `{"tld":"ai"}` |
| US federal trademarks on a name (up to 5) | `check_trademark` | `{"names":["Sample"]}` |
| Companies already called that (six US states and the UK) | `check_company_name` | `{"names":["Sample LLC"],"state":"TX"}` |
| Domain, handles, trademarks and company registers in one call | `check_brand_readiness` | `{"name":"sample.com"}` |
| Working project on a temporary URL (`*.vercel.app`, `*.netlify.app`, `*.pages.dev`, `*.github.io`, `*.lovable.app`, `*.replit.app`, `*.onrender.com`) ready for its first custom domain | `domain_for_preview_url` | `{"url":"https://sample-app.vercel.app"}` |

## How to work

1. **Learn what is being named.** In a code repository, read `README.md` and the package file first. Otherwise ask nothing the person already said.
2. **Write 20 to 25 candidates.** Mix two short real words, short made-up words that are easy to say, and a verb with a noun. No hyphens, no digits, nobody else's brand.
3. **Check them in one `check_availability` call.** Drop everything that is not available. If fewer than five are left, write new candidates and check again, or call `find_domains`.
4. **Show at most five, best first.** For each: the domain, its price in the first year and in the years after, and the link that came back with it.
5. **Before the person settles on one,** offer to look it up in the trademark and company registers.

When a `.com` is taken, check the same name in the endings that suit the project before giving up on it.

## Reading the answers

- `available: null` means it could not be confirmed. Never call it free.
- Free now is not reserved. Say when you checked.
- `is_premium` is a name the registry itself sells at a higher price. Say so.
- A taken domain with `for_sale` has an owner who is selling it. The link opens that listing.
- `.ai` is sold for two years at a time.

## Projects already on a temporary preview URL

When a developer has a working deployment on `*.vercel.app`, `*.netlify.app`, `*.pages.dev`, `*.github.io/repo`, `*.lovable.app`, `*.replit.app`, `*.onrender.com`, `*.up.railway.app`, `*.fly.dev`, `*.framer.website`, `*.webflow.io`, or `*.hf.space`, call `domain_for_preview_url` with that URL. It strips deployment suffixes, checks exact and clean `.com` availability live, returns all-in registration and renewal prices, direct register links, and the DNS records (`A`, `CNAME`, `TXT`) for that host.

## Without tools and without a shell

Open `https://findadomain.name/check-names?names=first-idea.dev,second-idea.com`, which shows the same check as a page.

## What it does not do

It does not buy or reserve a domain, change DNS or give legal advice. The names and ideas you check are sent to findadomain.name to be looked up. Findadomain.name earns a commission on some registrar links, and the price stays the same for the buyer.
