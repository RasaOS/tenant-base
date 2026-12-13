# tenant-base

**Version:** 0.1.1 · `rasa.tenant.base` · public

The generic **RasaOS tenant**: the folder every RasaOS install starts from,
ready to use the moment it lands. `rasa.recipe.rasaos` makes it the
deployment's project at `/rasa/app`; on a plain host, copy it anywhere.

```sh
curl -fsSL https://raw.githubusercontent.com/RasaOS/tenant-base/main/install.sh | sh
```

That clones this tenant at its released tag into `./rasa-tenant` (or the folder
you pass: `| sh -s -- ~/work/brain`), makes it a fresh git repo of your own, and
installs the pinned Elements below. Nothing is written outside that folder.
Needs `git` and `python3`. Read [`install.sh`](install.sh) first if you like; it
is 30 lines.

By hand, the same thing:

```sh
git clone https://github.com/RasaOS/tenant-base my-tenant && cd my-tenant
rm -rf .git && git init          # it's yours now: a tenant is an instance, not a dependency
bin/setup                        # installs the pinned Elements below (≈5 s)
```

## Try it: find a file by describing it

Open the folder in Claude Code (or any agent that reads `AGENTS.md`) and say
`run files-setup`. It learns your OS, your drives and which native search
answers (Spotlight, Windows Search, locate…), asks where each kind of your work
lives, and builds a private local index. Then:

```text
/search there's a document about a medical review from 2006
```

It runs the index, the platform's own search and name search together, ranks
by agreement, date and what you've confirmed before, and shows the best
matches with why each one matched. The index never leaves your machine.

| Installed | Pin | What it gives you |
|---|---|---|
| `rasa.tenant.core` | v1.5.0 | the tenant brain |
| `rasa.module.tasks` | v1.0.0 | `/task`, `/backlog`, `/roadmap` |
| `rasa.module.notes` | v0.2.0 | `/note`, `/decide` |
| `rasa.module.files` | v0.1.0 | `/search` for files, `files-setup`, `files-manage` |
| `rasa.core` | v0.6.0 | `.rasa/`, the `rasa` CLI, `/sync` `/promote` `/whoami` `/scaffold` `/codify` `/flow` |

Structure on day one: `AGENTS.md` (the contract every agent reads),
`CLAUDE.md`, `work/` (projects and repos), `inbox/` (to be sorted), and the
`.rasa/` substrate (rules, templates, stamps, flows, functions, hooks,
identity).

## Make it yours

1. In `rasa.json`, rename it (`<publisher>.tenant.<id>`) and drop `rasa.template`.
2. Fill `.rasa/deployment.md`.
3. Add domains (`rasa.domain.code`, `rasa.domain.legal`, …) to `requires.elements` with a `tag` pin, and run `bin/setup --only <name>`.
4. Run `files-setup`, then `.rasa/bin/rasa hooks install`.

`bin/setup --dry-run` shows what it would install. `RASA_ORG_URL` points it
at a mirror or a folder of local clones.
