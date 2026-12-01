#!/usr/bin/env bash
# Trae los últimos cambios de las apps originales (github.com/storytold/<app>) a apps/<app>,
# conservando tus modificaciones.
#
# Uso: scripts/actualizar-apps.sh                 -> actualiza todas las carpetas de apps/
#      scripts/actualizar-apps.sh wordcraft cadcraft  -> solo esas
#
# Requisito: árbol de trabajo limpio (haz commit antes).
# Solo descarga el último commit de cada app, no su historial completo.
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"

if [ $# -eq 0 ]; then
  set -- $(ls apps)
fi

if ! git diff --quiet || ! git diff --cached --quiet; then
  echo "Hay cambios sin guardar. Haz commit antes de actualizar." >&2
  exit 1
fi

fallos=()
for app in "$@"; do
  url="https://github.com/storytold/$app.git"
  echo "==> $app"
  if ! git fetch -q --depth 1 "$url" main; then
    echo "    No se pudo descargar $url" >&2; fallos+=("$app"); continue
  fi
  nuevo=$(git rev-parse FETCH_HEAD)
  actual=$(git log -1 --grep="^git-subtree-dir: apps/$app\$" --format=%B \
           | sed -n 's/^git-subtree-split: //p')
  if [ "$nuevo" = "$actual" ]; then
    echo "    Ya está al día."; continue
  fi
  if ! git subtree merge --prefix="apps/$app" "$nuevo" --squash \
       -m "Actualizar $app desde storytold/$app"; then
    echo "    Conflicto en $app: resuélvelo, haz commit y vuelve a ejecutar el script." >&2
    exit 1
  fi
done

if [ ${#fallos[@]} -gt 0 ]; then
  echo "No se actualizaron: ${fallos[*]}" >&2
  exit 1
fi
echo "Listo."
