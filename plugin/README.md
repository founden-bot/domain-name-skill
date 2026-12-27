# Findadomain Plugin for Claude

Connect Claude to Findadomain to generate brandable names and verify live domain availability, first-year and renewal registrar prices, US federal trademarks, and company registrations via the Findadomain remote MCP server.

## What this plugin includes

- **Remote MCP server (`findadomain`):** Public Streamable HTTP MCP server requiring no account and no API key.
- **Skill (`domain-name-finder`):** Guides Claude to check every candidate domain live before suggesting it, present only confirmed available names with first-year and renewal pricing, and offer trademark and company-register checks before a user commits to a name.

## Included tools

- `find_domains`: Generate available domain ideas for a business, product, app, or project description in chosen top-level domains.
- `check_availability`: Verify live registry availability for a batch of up to 25 candidate domain names in one call.
- `search_domain`: Check one name across multiple extensions with live first-year and renewal quotes.
- `compare_registrar_prices`: Compare first-year registration and renewal prices across registrars for a top-level domain.
- `check_trademark`: Screen up to 5 candidate names against live US federal trademark records (USPTO).
- `check_company_name`: Check candidate names against state and national business entity registers (Texas, New York, Pennsylvania, Colorado, Oregon, Connecticut, and the UK).
- `check_brand_readiness`: Run domain availability, social handle, trademark, and company-register checks together in one call.

## Data handling and disclosures

- **Minimal data sent:** Only the explicit names, ideas, or extensions you ask to look up are sent to the Findadomain MCP server. No workspace files, code, or account credentials are transmitted.
- **No purchases or legal advice:** The plugin does not register or reserve domains, modify DNS records, or provide legal advice.
- **Affiliate disclosure:** Registration links returned by the service open the Findadomain website, which may earn a commission on some registrar links at no extra cost to the buyer.
- **Privacy and support:** The Privacy Policy and support contact are published on the Findadomain website.
