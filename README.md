# Claude Power Pack

**The best Claude Code plugins, skills and MCP servers in one install. Nineteen hand-picked plugins. One command. Pinned, credited, and installed straight from their authors.**

[Install](#install) · [Ask Claude to install it](#install-by-asking-claude) · [What's inside](#whats-inside) · [How it works](#how-it-works) · [Security](SECURITY.md)

[![validate](https://github.com/llswayam690-cmd/claude-power-pack/actions/workflows/validate.yml/badge.svg?branch=main)](https://github.com/llswayam690-cmd/claude-power-pack/actions/workflows/validate.yml)
![plugins](https://img.shields.io/badge/plugins-19-e8b04b)
![pinned](https://img.shields.io/badge/every%20plugin-commit%20pinned-6fb58e)
[![license](https://img.shields.io/badge/license-MIT-7aa7e0)](LICENSE)

![Claude Power Pack: nineteen plugins, one command](assets/banner.png)

Good Claude Code plugins are scattered across dozens of repos. Finding them means adding a marketplace for each, guessing which ones are worth it, and hoping the next upstream update doesn't change what runs on your machine.

Claude Power Pack does that work once. It's a plugin marketplace that points to 19 proven plugins, from memory and task planning to design taste, security audits and research, each locked to a tested commit. Nothing is copied here: every plugin installs from its author's own repo, so credit and licenses stay with them.

## Why it's different

- **One install.** One script, or one sentence to Claude, sets up everything. Or pick only the categories you want.
- **Pinned, not floating.** Every plugin is locked to a full commit SHA. An upstream force-push or a compromised release doesn't reach you until a maintainer reviews it and bumps the pin.
- **Credited, not copied.** Plugins come from their original repos. No stale forks, no license problems.
- **Checked in CI.** Every PR and a weekly job confirm that each pin still exists upstream and nothing points anywhere unexpected.

## Who it's for

- **Web developers** who want the best Claude Code plugins for building websites: frontend design skills, UI/UX design systems and diagrams that keep pages from looking AI-generated.
- **Teams shipping to production** who need Claude Code security plugins: OWASP reviews, vulnerability scans, and audits for accessibility, SEO, dependencies and deployment.
- **Anyone new to Claude Code** who wants a solid starter set of Claude skills and MCP servers without hunting through dozens of repos.
- **Founders and makers** who want Claude to research a topic, stress-test an idea or rewrite AI-sounding text.

## What's inside

Six categories, 19 plugins. Install all of them or just the ones you need.

<table>
  <tr>
    <td width="50%"><a href="#workflow"><img src="assets/cat-workflow.png" alt="Workflow: claude-mem, taskmaster, karpathy-skills, ponytail"></a></td>
    <td width="50%"><a href="#design"><img src="assets/cat-design.png" alt="Design: ui-ux-pro-max, impeccable, hallmark, taste-skill, diagram-design, frontend-design, superdesign"></a></td>
  </tr>
  <tr>
    <td><a href="#security"><img src="assets/cat-security.png" alt="Security: claude-security, owasp-security, audit"></a></td>
    <td><a href="#research-and-ideas"><img src="assets/cat-research.png" alt="Research: last30days, shark-skill, court-skill"></a></td>
  </tr>
  <tr>
    <td><a href="#writing"><img src="assets/cat-writing.png" alt="Writing: humanizer"></a></td>
    <td><a href="#backend-opt-in"><img src="assets/cat-backend.png" alt="Backend (opt-in): firebase"></a></td>
  </tr>
</table>

### Workflow
| Plugin | What it does | Author |
|---|---|---|
| **claude-mem** | Memory across sessions: search past work, handoffs, reports (30 skills + MCP) | [thedotmack](https://github.com/thedotmack/claude-mem) |
| **taskmaster** | Turn a PRD into tasks with dependencies (46 commands, 3 agents) | [eyaltoledano](https://github.com/eyaltoledano/claude-task-master) |
| **andrej-karpathy-skills** | Guidelines that cut common LLM coding mistakes | [multica-ai](https://github.com/multica-ai/andrej-karpathy-skills) |
| **ponytail** | Pushes toward the simplest solution that works | [DietrichGebert](https://github.com/DietrichGebert/ponytail) |

### Design
| Plugin | What it does | Author |
|---|---|---|
| **ui-ux-pro-max** | Styles, palettes, fonts, design systems, banners, brand, slides (6 skills) | [nextlevelbuilder](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) |
| **impeccable** | Critique, polish, harden and animate a UI (1 skill, 4 agents) | [pbakaus](https://github.com/pbakaus/impeccable) |
| **hallmark** | New sites and pages that don't look AI-generated | [Nutlope](https://github.com/Nutlope/hallmark) |
| **taste-skill** | Art direction for sites, dashboards and app screens | [Leonxlnx](https://github.com/Leonxlnx/taste-skill) |
| **diagram-design** | 40+ diagram types as HTML/SVG; imports draw.io, Mermaid, Excalidraw | [cathrynlavery](https://github.com/cathrynlavery/diagram-design) |
| **frontend-design** | Official Anthropic frontend design plugin | [anthropics](https://github.com/anthropics/claude-plugins-official) |
| **superdesign** | Design on the Superdesign canvas (uses their hosted service) | [superdesigndev](https://github.com/superdesigndev/superdesign-skill) |

### Security
| Plugin | What it does | Author |
|---|---|---|
| **claude-security** | Official Anthropic scanner: agents find vulnerabilities and propose patches | [anthropics](https://github.com/anthropics/claude-plugins-official) |
| **owasp-security** | OWASP Top 10:2025, ASVS 5.0, LLM and agentic Top 10 reviews | [agamm](https://github.com/agamm/claude-code-owasp) |
| **audit** | 13 audits: security, deps, a11y, SEO, forms, responsive, deploy, compliance | [soreavis](https://github.com/soreavis/claude-audit-skills) |

### Research and ideas
| Plugin | What it does | Author |
|---|---|---|
| **last30days** | What people said about a topic in the last 30 days (Reddit, X, HN, YouTube, GitHub…) | [mvanhorn](https://github.com/mvanhorn/last30days-skill) |
| **shark-skill** | Pitch an idea to 5 skeptical Claude investors | [alexyc9381](https://github.com/alexyc9381/shark-skill) |
| **court-skill** | Put an idea on trial in front of a 12-Claude jury | [alexyc9381](https://github.com/alexyc9381/court-skill) |

### Writing
| Plugin | What it does | Author |
|---|---|---|
| **humanizer** | Rewrites AI-sounding text so it reads like you | [blader](https://github.com/blader/humanizer) |

### Backend (opt-in)
| Plugin | What it does | Author |
|---|---|---|
| **firebase** | Official Firebase MCP: Firestore, auth, functions, hosting. Needs a Firebase account | [anthropics](https://github.com/anthropics/claude-plugins-official) |

## Install

### Install by asking Claude

In **Claude Code** (terminal, VS Code, JetBrains or the desktop app's Code tab), paste:

```
Install all the plugins from https://github.com/llswayam690-cmd/claude-power-pack
```

Claude reads the instructions below, shows you the list and asks before installing. Restart Claude Code when it's done.

This works only in Claude Code. The claude.ai chat and the mobile apps can't install plugins.

<details>
<summary><b>Instructions for Claude</b> (agents: follow these)</summary>

1. Show the user the plugin list from the "What's inside" section and confirm which categories they want. Plugins run third-party code on their machine, so don't skip this.
2. Add the marketplace: `claude plugin marketplace add llswayam690-cmd/claude-power-pack`
3. For each plugin the user chose, run `claude plugin install <name>@claude-power-pack`. Names and categories are in [`plugins.txt`](plugins.txt). Leave out `firebase` unless they ask for it.
4. Report which plugins installed and which failed, then tell the user to restart Claude Code.

If the user would rather run a script, clone the repo and run `install.ps1 -Yes` (Windows) or `./install.sh --yes` (macOS/Linux), adding `-Only`/`--only` for the categories they picked. `-Yes` skips the script's own prompt, which can't be answered from a non-interactive shell, so confirm with the user before you run it.

</details>

### Install from inside Claude Code

```
/plugin marketplace add llswayam690-cmd/claude-power-pack
```

Then open `/plugin` and pick what you want, or install one directly:

```
/plugin install impeccable@claude-power-pack
```

### Install with the script

You need [Claude Code](https://code.claude.com) installed, with `claude` on your PATH.

```bash
git clone https://github.com/llswayam690-cmd/claude-power-pack.git
cd claude-power-pack
```

| | Windows (PowerShell) | macOS / Linux |
|---|---|---|
| Everything (except backend) | `.\install.ps1` | `./install.sh` |
| Just design + security | `.\install.ps1 -Only design,security` | `./install.sh --only design,security` |
| Everything except one | `.\install.ps1 -Skip taskmaster` | `./install.sh --skip taskmaster` |
| Include Firebase | `.\install.ps1 -IncludeBackend` | `./install.sh --include-backend` |
| Preview, change nothing | `.\install.ps1 -DryRun` | `./install.sh --dry-run` |
| Track GitHub for updates | `.\install.ps1 -Repo llswayam690-cmd/claude-power-pack` | `./install.sh --repo llswayam690-cmd/claude-power-pack` |

The script lists what it will install and asks before changing anything. Restart Claude Code afterwards.

## How it works

```
claude-power-pack/.claude-plugin/marketplace.json
│
├── claude-mem      →  github.com/thedotmack/claude-mem        @ 325afb6
├── impeccable      →  github.com/pbakaus/impeccable           @ df3a4ab
├── claude-security →  github.com/anthropics/claude-plugins-…  @ 0fbfda5
└── … 16 more, each pinned to a full 40-character commit
```

This repo is a standard Claude Code plugin marketplace. Each entry names the upstream repo, the sub-folder if the plugin lives in one, and the exact commit. Claude Code fetches that commit from the author's repo. The install scripts are thin wrappers around `claude plugin marketplace add` and `claude plugin install`.

## Before you install

Plugins are code from 15+ different authors. They can run hooks and MCP servers on your machine with your permissions. [SECURITY.md](SECURITY.md) explains what pinning protects against, and what it doesn't.

Some plugins overlap: there are several design skills, and you may already use a memory tool. Every installed plugin adds to each session's context, so `-Only` is worth using.

## Updating

Pins only move when a maintainer bumps them after checking the new version. If you added the marketplace from GitHub, run `/plugin marketplace update claude-power-pack` in Claude Code to pick up the latest bumps.

## Contributing

Want to add or bump a plugin? See [CONTRIBUTING.md](CONTRIBUTING.md). In short: edit the manifest, pin a full commit, mirror the entry in `plugins.txt`, and run:

```bash
python -m unittest discover -s tests
python tests/validate.py --online
```

## Credits and license

Every plugin belongs to its author and keeps its own license. See [CREDITS.md](CREDITS.md). The files in this repo are [MIT](LICENSE).

Not affiliated with or endorsed by Anthropic.
