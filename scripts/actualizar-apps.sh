#!/usr/bin/env bash
# Trae los últimos cambios de las apps originales (storytold/*) a apps/<nombre>.
# Uso: scripts/actualizar-apps.sh            -> actualiza todas
#      scripts/actualizar-apps.sh wordcraft  -> actualiza solo una
# Requisitos: árbol de trabajo limpio (haz commit antes).
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"

if [ $# -eq 0 ]; then set -- wordcraft gridcraft deckcraft; fi

if ! git diff --quiet || ! git diff --cached --quiet; then
  echo "Hay cambios sin guardar. Haz commit antes de actualizar." >&2
  exit 1
fi

for app in "$@"; do
  echo "==> Actualizando $app"
  git subtree pull --prefix="apps/$app" "https://github.com/storytold/$app.git" main --squash \
    -m "Actualizar $app desde storytold/$app"
done
echo "Listo. Si hay conflictos con tus cambios, resuélvelos y haz commit."
