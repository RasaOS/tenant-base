# Changelog — tenant-base

## 0.1.1 — 2026-12-12

- Pins moved to released tags: `rasa.core` v0.6.0 (was commit `228275d`) and `rasa.tenant.core` v1.5.0 (corpus-ready, `nature`).

## 0.1.0 — 2026-12-12

First release: the generic RasaOS tenant, which `rasa.recipe.rasaos` always
installs.
- `requires.elements`: tenant.core v1.4.1, module.tasks v1.0.0, module.notes v0.2.0, module.files v0.1.0, and rasa.core pinned to commit `228275d` until core v0.6.0 is tagged.
- `bin/setup` fetches each pin and installs it with rasa.core's reference `bin/init`, with rasa.core last so its universal skills win.
- AGENTS.md, CLAUDE.md, `work/`, `inbox/`, and a `.gitignore` that keeps kit clones, corpora data and logs out of git.
- Tested: a fresh copy set up in 5 s; 15 skills; `rasa check` 0 errors; `rasa status` speaks as the tenant (needs core `228275d`).
