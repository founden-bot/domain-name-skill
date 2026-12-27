---
name: domain-name-finder
description: Finds names for a startup, product, package, app, or shop whose domain can still be registered, and checks a list of names live at the registries using the Findadomain MCP server. Use before suggesting any domain or business name, when someone asks whether a domain is free, or when comparing registration and renewal prices.
license: MIT
---

# Domain name finder

Names recalled from memory are usually registered already. Check every candidate live through the connected `findadomain` MCP server before showing it, and present only names confirmed as available.

Read the human summary in the tool response, and use the structured fields when sorting or comparing options.

## Which tool to use

| What the user wants | Tool | Parameters |
| --- | --- | --- |
| Available names for an idea | `find_domains` | `idea` (short description), `tlds` (array of extensions such as `"com"`, `"ai"`, `"dev"`) |
| Check which names from a list are free (up to 25) | `check_availability` | `domains` (array of up to 25 full domain candidates) |
| Check one name across extensions with prices | `search_domain` | `name` (base label), `tlds` (array of extensions) |
| Compare registrar first-year and renewal prices for an extension | `compare_registrar_prices` | `tld` (single extension such as `"com"` or `"ai"`) |
| Check US federal trademarks (up to 5 names) | `check_trademark` | `names` (array of candidate brand names) |
| Check existing company registers (six US states and the UK) | `check_company_name` | `names` (array of company names), `state` (optional US state code) |
| Check domain, handles, trademarks, and company registers together | `check_brand_readiness` | `name` (candidate domain or brand name) |

## Workflow

1. **Understand what is being named.** If the user points to a project or workspace description, read only the relevant summary needed to understand the concept. Otherwise do not ask again for details already provided.
2. **Draft 20 to 25 candidates.** Mix two short real words, short pronounceable coined words, and verb-noun pairs. Avoid hyphens, digits, and existing brands.
3. **Check candidates in one `check_availability` call.** Drop every unavailable name. If fewer than five are available, draft fresh candidates and check again, or call `find_domains`.
4. **Show up to five options, strongest first.** For each available name, show the domain, its first-year price, its renewal price, and the registration link returned by the tool.
5. **Offer clearance checks before finalizing.** Before the user settles on a name, offer to run `check_trademark`, `check_company_name`, or `check_brand_readiness`.

If the primary extension is taken, check relevant alternative extensions for the same name before discarding it.

## Reading tool responses

- `available: null` means availability could not be confirmed. Never describe it as available.
- Availability is live at the time of the lookup and is not reserved. Mention when it was checked.
- `is_premium` indicates a registry-priced premium domain at a higher price. State that clearly.
- A taken domain with `for_sale` is listed on an aftermarket marketplace; pass along the returned listing link if relevant.
- Two-year minimum registrations apply to `.ai` domains.

## Scope and boundaries

- Send only the explicit naming ideas, candidate names, or extensions the user asks to check. Do not transmit unrelated conversation text or workspace files.
- This plugin does not purchase or reserve domains, change DNS, or provide legal advice.
- Registration links returned by the tools open the Findadomain website, which may earn a commission on some registrar links at no extra cost to the buyer.
