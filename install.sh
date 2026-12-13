#!/bin/sh
# RasaOS one-line install: a ready tenant folder with the brain installed.
#
#   curl -fsSL https://raw.githubusercontent.com/RasaOS/tenant-base/main/install.sh | sh
#   curl -fsSL …/install.sh | sh -s -- ~/my-tenant      # choose the folder
#
# Clones rasa.tenant.base at a released tag into DIR (default ./rasa-tenant),
# makes it a fresh repo of your own, and runs bin/setup to install the pinned
# Elements. Nothing is installed outside DIR. Needs git and python3.
# RASA_TENANT_TAG picks another release; RASA_ORG_URL points at a mirror.
set -eu
TAG="${RASA_TENANT_TAG:-v0.1.1}"
ORG="${RASA_ORG_URL:-https://github.com/RasaOS}"
DIR="${1:-rasa-tenant}"

for t in git python3; do
  command -v "$t" >/dev/null 2>&1 || { echo "install: needs $t" >&2; exit 1; }
done
if [ -e "$DIR" ] && [ -n "$(ls -A "$DIR" 2>/dev/null)" ]; then
  echo "install: $DIR exists and is not empty; name another folder" >&2; exit 1
fi

echo "→ RasaOS tenant $TAG into $DIR"
git -c advice.detachedHead=false clone -q --depth 1 --branch "$TAG" "$ORG/tenant-base" "$DIR"
cd "$DIR"
rm -rf .git install.sh
git init -q
python3 bin/setup
git add -A && git -c user.name="${GIT_AUTHOR_NAME:-rasa}" -c user.email="${GIT_AUTHOR_EMAIL:-rasa@localhost}" commit -qm "RasaOS tenant from rasa.tenant.base $TAG" || true
echo
echo "Open $DIR in Claude Code (or any agent that reads AGENTS.md) and say: run files-setup"
