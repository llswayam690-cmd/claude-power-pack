# Security

## What you're trusting

Installing this pack runs code from every plugin's author. A Claude Code plugin can ship:

- **Hooks**: shell commands that run automatically on events like tool calls or session start.
- **MCP servers**: long-running local processes with your user's file and network access.
- **Skills, commands and agents**: instructions that steer what Claude does in your projects.

Install only the categories you need, and skim a plugin's `hooks/` and `.mcp.json` before trusting it.

## What this repo does to reduce risk

- **Every plugin is pinned to a full commit SHA.** An upstream force-push, a compromised maintainer account or a malicious new release does not reach you until a maintainer here reviews it and bumps the pin.
- **CI rejects unpinned entries**, non-GitHub URLs, local copies and path traversal in sub-folder paths (`tests/validate.py`).
- **The install scripts never download and run remote scripts.** They only call `claude plugin marketplace add` and `claude plugin install` with names checked against a strict pattern.
- **Nothing is copied into this repo**, so there is no stale fork to drift from upstream.

## What pinning does not protect against

- A pinned commit that was already malicious or vulnerable when it was pinned.
- Plugins that download more code at runtime (for example via `npx`/`uvx` in an MCP config) — those fetches are not pinned by this repo.
- Hosted services a plugin talks to (Superdesign, Firebase, research APIs used by last30days).

## Reporting

Found a problem in a pinned plugin? Open an issue here so the pin can be reverted or removed, and report it to the plugin's own repository. For anything sensitive, use GitHub's private vulnerability reporting on this repo rather than a public issue.
