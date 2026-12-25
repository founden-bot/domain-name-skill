---
name: domain-name-finder
description: Finds a name and a domain that can still be registered, checked live at the domain registries. Use when someone is naming a project, app, startup, product, shop, newsletter or open source package, asks whether a domain is free or taken, needs a .com, .ai, .dev, .app or .io, asks what a domain costs to register or renew, or wants to know if a name is already a US trademark or a registered company. Also use before you suggest any domain yourself, because names that come to mind first are usually taken.
license: MIT
---

# Domain name finder

Names you think of from memory are mostly registered already. Check every name before the person sees it, and show only names that came back `available`.

The checks run at `https://findadomain.name/api/mcp`. No account, no key, nothing to install. One request is one JSON object with a tool name and its arguments:

```bash
curl -s https://findadomain.name/api/mcp \
  -A "findadomain-skill/1.0" \
  -H "Content-Type: application/json" \
  -H "Accept: application/json, text/event-stream" \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/call","params":{"name":"check_availability","arguments":{"domains":["first-idea.dev","second-idea.com"]}}}'
```

The answer to read is `result.content[0].text`. The same facts as data are in `result.structuredContent`. If your shell cuts long output, print the text alone: add `| python3 -c 'import json,sys; print(json.load(sys.stdin)["result"]["content"][0]["text"])'`, and ask for 12 names at a time.

The names in this file are samples. Never offer them.

## Which check to run

| The person wants | `name` | `arguments` |
| --- | --- | --- |
| To know if names are free (yours or theirs) | `check_availability` | `{"domains":["a.com","b.ai"]}`, up to 25 |
| One name at every ending, with prices | `search_domain` | `{"name":"sample"}`, optional `"tlds":["com","ai","dev"]` |
| New ideas that are free | `find_domains` | `{"idea":"a CLI that finds flaky tests","tlds":["com","dev"]}` |
| The price of an ending, first year and after | `compare_registrar_prices` | `{"tld":"ai"}` |
| To know if a name is a US trademark | `check_trademark` | `{"names":["Sample"]}`, up to 5 |
| To know if a company already has the name | `check_company_name` | `{"names":["Sample LLC"],"state":"TX"}`, up to 3 |

`find_domains` writes names with a model and can take 40 seconds. When its answer says `generating` or `first_names`, send the same request again after the seconds it gives.

## How to work

1. **Learn what is being named.** In a code project, read the README and the package file first. Ask only what you cannot find: who it is for, and whether it must be a .com.
2. **Write 20 to 25 names yourself.** You know the project, so your names fit better than a generator's. Mix three kinds: two real words joined in a new way, short invented words that can be said aloud, and a plain verb with the thing it acts on. Leave out hyphens, digits, odd spellings and other companies' names.
3. **Check them all in one `check_availability` request.** Choose the ending by what it is: .com for a business, .dev or .app for a tool or an app, .ai only where the product is about AI. Drop everything that is not `available: true`. If fewer than five are left, write another batch.
4. **Look at what it costs to keep.** `search_domain` gives the first year and the renewal. Say both: many endings cost a few dollars once and $30 to $90 every year after. A .ai is sold for two years at a time.
5. **Check the last two or three names for trademarks** when it is for a business. Say what the register holds and leave the legal judgment to them.
6. **Show five names at most**, your favorite first. For each: the domain, one line on why it fits, the first year and the renewal, and the register link from the answer as it was given.

## Reading the answers

- `available: null` means the check did not get an answer. Say "not confirmed" or ask again. Never call it free.
- Free now is not reserved. Somebody else can register it in the next minute, so say when you checked.
- A name can be free and still cost thousands: `is_premium` marks a name the registry sells above its usual price. Say so.
- A taken name with `for_sale` can be bought from its owner. Give the link when the person had their heart set on it.
- After a 429 or a "try again" message, wait a minute and send fewer requests with more names in each.

## Without a shell

If you can open web pages but not run `curl`, open `https://findadomain.name/check-names?names=first-idea.dev,second-idea.com` for a list. Inside an MCP client, add `https://findadomain.name/api/mcp` as a remote server (Streamable HTTP, no sign-in) and call the same tools.

## What this does not do

It does not buy or reserve a domain, change DNS, or tell who owns one.

The names a person checks are sent to findadomain.name, which keeps the searched words without who asked. Findadomain.name earns a commission when somebody registers through some of the links. The price for them is the same.
