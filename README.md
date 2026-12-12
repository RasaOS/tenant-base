# tenant-base

**Version:** 0.1.0 · `rasa.tenant.base` · public

The generic **RasaOS tenant**: the folder every RasaOS install starts from,
ready to use the moment it lands. `rasa.recipe.rasaos` makes it the
deployment's project at `/rasa/app`; on a plain host, copy it anywhere.

```sh
git clone https://github.com/RasaOS/tenant-base my-tenant && cd my-tenant
rm -rf .git && git init          # it's yours now: a tenant is an instance, not a dependency
bin/setup                        # installs the pinned Elements below (≈5 s)
```

| Installed | Pin | What it gives you |
|---|---|---|
| `rasa.tenant.core` | v1.4.1 | the tenant brain |
| `rasa.module.tasks` | v1.0.0 | `/task`, `/backlog`, `/roadmap` |
| `rasa.module.notes` | v0.2.0 | `/note`, `/decide` |
| `rasa.module.files` | v0.1.0 | `/search` for files, `files-setup`, `files-manage` |
| `rasa.core` | `228275d` (→ v0.6.0 once tagged) | `.rasa/`, the `rasa` CLI, `/sync` `/promote` `/whoami` `/scaffold` `/codify` `/flow` |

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
