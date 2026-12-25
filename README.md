# Domain name finder

An agent skill that finds a name whose domain you can still register. Works in Claude Code, Codex, Cursor, Gemini CLI and any other assistant that reads `SKILL.md`.

Ask an assistant for a name and it will suggest ones that were taken years ago. This skill makes it check first, at the registries, and show only the names that are free, with what each costs in the first year and every year after.

```
npx skills add founden-bot/domain-name-skill
```

Or in Claude Code, as a plugin:

```
/plugin marketplace add founden-bot/domain-name-skill
/plugin install domain-name-finder@domain-names
```

Or copy `skills/domain-name-finder` into your project's `.claude/skills` or `.agents/skills`.

## Then ask

- "Name this project and find me a free .dev"
- "Is the .com of this repo's name taken? What else could I use?"
- "I need a .ai for a support bot, under $100 a year to keep"
- "Check these ten names and tell me which are trademarks"

## What it can look up

| Check | Where the answer comes from |
| --- | --- |
| Is a domain free | The ending's own registry, at the moment you ask |
| First year and renewal price | Registrars' current prices |
| US trademarks | The USPTO register |
| Company names | Business registers of six US states, and Companies House in the UK |

No account and no API key. It is one HTTPS request to `findadomain.name/api/mcp`, which is also a [remote MCP server](https://findadomain.name/mcp) if you prefer that.

## Good to know

The names you check are sent to findadomain.name. It keeps the searched words, without who asked. It cannot buy or reserve a domain.

Made by [Findadomain.name](https://findadomain.name). We earn a commission when somebody registers through some of the links in the answers. The price is the same for you.

MIT license. Something wrong or missing? Open an issue.
