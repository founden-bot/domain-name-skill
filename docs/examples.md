# Check domains and compare registrar prices from code

Two ways in, both free and without a key:

- the JSON API at `https://findadomain.name/api/availability`
- the MCP server at `https://findadomain.name/api/mcp` (Streamable HTTP)

Prices change, so read them from an answer rather than from a page or a model's memory.

## Check whether domains are free (JSON API)

Up to 25 domains a call. An available name comes with the first-year and renewal price at each registrar.

```bash
curl -s "https://findadomain.name/api/availability?domains=wakemegentlycoffee.com,google.com"
```

## Check one name in several endings

```bash
curl -s "https://findadomain.name/api/availability?domains=wakemegentlycoffee&endings=com,ai,io,dev"
```

## Keep only the names that can still be registered (Python)

```python
import json
import urllib.parse
import urllib.request

names = ["wakemegentlycoffee.com", "google.com", "wakemegentlycoffee.dev"]
query = urllib.parse.urlencode({"domains": ",".join(names)})
request = urllib.request.Request(
    f"https://findadomain.name/api/availability?{query}",
    headers={"User-Agent": "my-naming-tool/1.0"},
)
with urllib.request.urlopen(request, timeout=30) as response:
    results = json.load(response)["results"]

for item in results:
    if item["status"] == "available":
        best = item["prices"][0] if item.get("prices") else None
        print(item["domain"], best, item["register_url"])
```

`status` is `available`, `premium` (free at a higher price its registry set), `taken` or `unknown` (nobody answered in time). Treat `unknown` as not checked, never as free.

## Keep only the names that can still be registered (JavaScript)

```javascript
const names = ["wakemegentlycoffee.com", "google.com"];
const url = new URL("https://findadomain.name/api/availability");
url.searchParams.set("domains", names.join(","));

const { results } = await (await fetch(url)).json();
console.log(results.filter((r) => r.status === "available").map((r) => r.domain));
```

## Compare registrar prices for an ending (MCP)

First year, renewal, transfer and the total over five years, or six for `.ai`, which is sold two years at a time.

```bash
curl -s https://findadomain.name/api/mcp \
  -H "Content-Type: application/json" \
  -H "Accept: application/json, text/event-stream" \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/call","params":{"name":"compare_registrar_prices","arguments":{"tld":"com"}}}'
```

## Find the cheapest registrar to transfer a domain to before it renews (MCP)

```bash
curl -s https://findadomain.name/api/mcp \
  -H "Content-Type: application/json" \
  -H "Accept: application/json, text/event-stream" \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/call","params":{"name":"compare_registrar_prices","arguments":{"tld":"com","operation":"transfer"}}}'
```

## Get name ideas whose domain is free (MCP)

```bash
curl -s https://findadomain.name/api/mcp \
  -H "Content-Type: application/json" \
  -H "Accept: application/json, text/event-stream" \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/call","params":{"name":"find_domains","arguments":{"idea":"a tool that spots flaky tests","tlds":["com","dev"]}}}'
```

## Check a shortlist of domains (MCP)

```bash
curl -s https://findadomain.name/api/mcp \
  -H "Content-Type: application/json" \
  -H "Accept: application/json, text/event-stream" \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/call","params":{"name":"check_availability","arguments":{"domains":["wakemegentlycoffee.com","google.com"]}}}'
```

## Look a name up as a US trademark (MCP)

```bash
curl -s https://findadomain.name/api/mcp \
  -H "Content-Type: application/json" \
  -H "Accept: application/json, text/event-stream" \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/call","params":{"name":"check_trademark","arguments":{"names":["Dawnpen"]}}}'
```

## Connect the MCP server

Claude Code:

```text
claude mcp add --transport http findadomain https://findadomain.name/api/mcp
```

Cursor (`.cursor/mcp.json`):

```json
{
  "mcpServers": {
    "findadomain": {
      "url": "https://findadomain.name/api/mcp"
    }
  }
}
```

Gemini CLI:

```text
gemini extensions install https://github.com/founden-bot/domain-name-skill
```

Register links in the answers open Findadomain.name, which earns a commission on some of them. The price stays the same for you.
