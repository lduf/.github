#!/usr/bin/env bash
# Refuse toute action tierce qui n'est pas épinglée par un commit complet : un
# tag se déplace, et une action modifiée s'exécute avec les secrets des repos.
# Exemptés : les chemins locaux (./…) et les workflows de lduf/.github.
#   scripts/check-actions.sh [dossier]    (défaut : .github/workflows)
set -euo pipefail
dir="${1:-.github/workflows}"
bad=$(grep -rnE '^[[:space:]]*(-[[:space:]]+)?uses:' "$dir" --include='*.yml' --include='*.yaml' \
  | grep -vE 'uses:[[:space:]]*(\./|lduf/\.github/|[^@[:space:]]+@[0-9a-f]{40}([[:space:]]+#.*)?$)' || true)
if [ -n "$bad" ]; then
  echo "Actions à épingler par commit (« @<sha de 40 caractères> # vX.Y.Z ») :" >&2
  echo "$bad" >&2
  exit 1
fi
echo "Toutes les actions sont épinglées par commit."
