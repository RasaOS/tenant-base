# AGENTS.md — this RasaOS tenant

This folder is a **RasaOS tenant**: the home of one deployment's work. Every
agent here (Claude Code, Codex, any loop that reads AGENTS.md) shares this
contract.

Before creating any structure, read `.rasa/BRAIN.md`. Grow the brain with
`.rasa/bin/rasa new …` and check it with `.rasa/bin/rasa check`.

## What's installed

`bin/setup` installs these (see `rasa.json` → `requires.elements`):

| Element | What it gives you |
|---|---|
| `rasa.core` | the brain layer: `.rasa/`, the `rasa` CLI, `/sync` `/promote` `/whoami` `/scaffold` `/codify` `/flow` |
| `rasa.tenant.core` | the tenant brain: how this tenant runs its domains and modules |
| `rasa.module.tasks` | the task lifecycle: `/task`, `/backlog`, `/roadmap` |
| `rasa.module.notes` | notes |
| `rasa.module.files` | the host file manager: `/search` finds any file from a description; `files-setup` first |

## Where things go

| Folder | For |
|---|---|
| `work/` | the projects and repos this tenant works on (one folder each) |
| `inbox/` | things dropped here to be sorted (by an agent or the person) |
| `.rasa/local/` | this tenant's own rules, flows, functions, corpora |
| `.rasa/deployment.md` | who this deployment is for, and where it runs |

## First run

1. `bin/setup` if `.rasa/` isn't here yet.
2. Fill `.rasa/deployment.md`.
3. Run `files-setup` so `/search` knows this machine.
4. `.rasa/bin/rasa hooks install` for session hooks (Claude Code, Codex, git).
