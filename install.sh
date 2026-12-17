#!/usr/bin/env bash
# Installe des intégrations de ce dépôt dans Kibana (Fleet), toutes ou une sélection.
#   KIBANA_URL=https://mon-kibana:5601 KIBANA_API_KEY=xxxx ./install.sh all
#   KIBANA_URL=... KIBANA_API_KEY=... ./install.sh webex vmware_avi
# Les .zip viennent de la dernière release GitHub, ou de ./build/packages/<nom>.zip s'il existe.
set -euo pipefail

REPO="zmour/elastic-integrations"
: "${KIBANA_URL:?Définir KIBANA_URL (ex. https://mon-kibana:5601)}"
: "${KIBANA_API_KEY:?Définir KIBANA_API_KEY (clé API Kibana avec droits Fleet/Integrations)}"
KIBANA_URL="${KIBANA_URL%/}"
RELEASE_URL="${RELEASE_URL:-https://github.com/$REPO/releases/latest/download}"
cd "$(dirname "$0")"

[ $# -gt 0 ] || { echo "Usage: $0 all | <nom> [<nom>...]   (noms : ls packages/)"; exit 1; }
if [ "$1" = "all" ]; then set -- $(ls packages); fi

tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
ok=0; ko=0
for name in "$@"; do
  [ -d "packages/$name" ] || { echo "✗ $name : intégration inconnue"; ko=$((ko+1)); continue; }
  zip="build/packages/$name.zip"
  if [ ! -f "$zip" ]; then
    zip="$tmp/$name.zip"
    curl -fsL -o "$zip" "$RELEASE_URL/$name.zip" || { echo "✗ $name : téléchargement impossible"; ko=$((ko+1)); continue; }
  fi
  code=$(curl -s -o "$tmp/resp" -w '%{http_code}' -X POST "$KIBANA_URL/api/fleet/epm/packages" \
    -H "Authorization: ApiKey $KIBANA_API_KEY" -H 'kbn-xsrf: true' -H 'Content-Type: application/zip' \
    --data-binary "@$zip")
  if [ "$code" = "200" ]; then echo "✓ $name"; ok=$((ok+1))
  else echo "✗ $name : HTTP $code $(head -c 300 "$tmp/resp")"; ko=$((ko+1)); fi
done
echo "Installées : $ok — Échecs : $ko"
[ "$ko" -eq 0 ]
