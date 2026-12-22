# SearchSpot plugins — agent guide

This repository is **public**. It holds only the packages that install SearchSpot into Claude
and ChatGPT. The MCP server they connect to, its tools and all operational detail live in
SearchSpot's private repositories.

## What may be committed

Only what a user or a directory reviewer needs to see. `scripts/check-public.sh` enforces an
allowlist of paths; extend it deliberately when a new kind of file is truly public.

Never commit:
- credentials of any kind (API keys, OAuth client secrets, reviewer logins, tokens) — the
  directories take these through their portals, never through the package;
- internal hosts or environments (beta, cluster-internal names, localhost ports);
- private source paths, plan quotas, pricing tactics, roadmap or launch checklists — the
  submission checklist is in the private backend repo, `docs/MCP_DIRECTORY_SUBMISSION.md`;
- built artifacts (`dist/`, `*.zip`) — CI builds them.

## Layout

| Path | What |
|---|---|
| `claude/` | Claude plugin. Everything it uses must be inside this folder (the directory installs only it). |
| `claude/skills/` | The only copy of the skills; the ChatGPT build copies them in. |
| `chatgpt/` | ChatGPT manifest (`plugin.json`, `mcp.json`, logo); zipped by `scripts/build-chatgpt.sh`. |
| `server.json` | MCP Registry entry; published by the release workflow. |
| `.claude-plugin/marketplace.json` | Lets Claude Code install `claude/` straight from this repo. |

## Rules

- **Tools are not defined here.** Tool names, titles, hints and descriptions come from the server;
  both directories re-read it, so a tool change needs no package change. When the README lists
  tools or their read/write/destructive grouping, keep it in step with the server's hints.
- **Skills describe, they don't command.** Directory review rejects instructions that tell the
  model to call tools the user did not ask for, override system instructions, fetch behaviour
  from elsewhere, or promote products. Describe what each tool does and when it fits.
- **No upsell.** Nothing here may offer plans, upgrades, pricing or discounts (ChatGPT's
  directory forbids it). Payment happens only on SearchSpot checkout.
- **Disclose behaviour in `claude/README.md`.** Every host contacted and what is sent; the
  Claude directory's security scan compares the plugin against its README.
- **Versioning.** Raise `version` in `claude/.claude-plugin/plugin.json`,
  `chatgpt/plugin.json` and `server.json` together whenever their listing, logo, skills or server URL change, then tag
  `v<version>`.
- **Directory rules that bite:** plugin `name` lowercase-hyphenated; README of 40+ words; no
  `.DS_Store`, symlinks or binaries other than PNG/JPEG/GIF/WebP/SVG/fonts in `claude/`; files
  under 256 KiB; remote MCP URLs `https://`. ChatGPT: at most 3 `defaultPrompt`s of 128
  characters, `shortDescription` of at most 30, no `.app.json`.

## Before pushing

```bash
claude plugin validate ./claude
claude plugin validate .
./scripts/build-chatgpt.sh
./scripts/check-public.sh
```

Commit subjects: short and imperative (`feat: …`, `fix: …`, `docs: …`).
