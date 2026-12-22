# SearchSpot plugins

Use [SearchSpot](https://www.searchspot.ai) from Claude and ChatGPT: search hotels, flights,
places, tours and weather with live prices, keep trips with price watches and reminders, and
hand off to SearchSpot checkout to book.

Both plugins connect to the SearchSpot MCP server at `https://api.searchspot.ai/api/mcp` and
sign you in with your SearchSpot account (OAuth). Neither runs code on your machine.

| Folder | For | Install |
|---|---|---|
| [`claude/`](claude) | Claude (claude.ai, desktop, Claude Code) | From the Claude plugin directory, or in Claude Code: `/plugin install searchspot --marketplace searchspot/searchspot-plugins` |
| [`chatgpt/`](chatgpt) | ChatGPT | From the ChatGPT plugin directory |

Other MCP clients: [`server.json`](server.json) describes the server for the MCP Registry.

Prefer no plugin? Add `https://api.searchspot.ai/api/mcp` as a custom connector in Claude or
ChatGPT. The plugin adds a skill that guides the planning and booking flow.

What each plugin sends, how sign-in works and the full tool list: [claude/README.md](claude/README.md).

## Development

`claude/skills/` is the only copy of the skills; the ChatGPT package build copies them in.

```bash
claude plugin validate ./claude     # Claude plugin
claude plugin validate .            # marketplace
./scripts/build-chatgpt.sh          # checks and builds dist/searchspot-chatgpt.zip
./scripts/check-public.sh           # only allowed files, no credentials
```

CI runs the same checks on every pull request. Tagging `v*` attaches the ChatGPT package to a
GitHub release and publishes `server.json` to the [MCP Registry](https://registry.modelcontextprotocol.io).

## Support

[searchspot.ai/contact-us](https://www.searchspot.ai/contact-us) ·
[Privacy policy](https://www.searchspot.ai/privacy-policy) ·
[Terms](https://www.searchspot.ai/terms-of-service)

## License

[MIT](LICENSE)
