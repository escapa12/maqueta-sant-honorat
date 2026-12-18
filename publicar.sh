#!/usr/bin/env bash
# Publica una nova versió de la maqueta a GitHub Pages.
# Ús (des de la carpeta del repositori):  ./publicar.sh [ruta al zip]
# Per defecte agafa ~/Downloads/maqueta-web.zip
set -euo pipefail
cd "$(dirname "$0")"
ZIP="${1:-$HOME/Downloads/maqueta-web.zip}"
[ -f "$ZIP" ] || { echo "No trobo $ZIP"; exit 1; }
git rev-parse --is-inside-work-tree >/dev/null
TMP="$(mktemp -d)"
unzip -q "$ZIP" -d "$TMP"
SRC="$TMP/maqueta-web"
rsync -a --delete "$SRC/site/" site/
for f in README.md publicar.sh .gitignore; do [ -f "$SRC/$f" ] && cp "$SRC/$f" "$f"; done
rsync -a "$SRC/.github/" .github/
rm -rf "$TMP"
chmod +x publicar.sh
git add -A
if git diff --cached --quiet; then echo "No hi ha canvis."; exit 0; fi
git commit -q -m "Actualització $(date +%Y-%m-%d\ %H:%M)"
git push -q
echo "Pujat. Esperant el desplegament…"
sleep 8
gh run watch -R escapa12/maqueta-sant-honorat --exit-status "$(gh run list -R escapa12/maqueta-sant-honorat --limit 1 --json databaseId -q '.[0].databaseId')"
echo "Fet: https://escapa12.github.io/maqueta-sant-honorat/"
