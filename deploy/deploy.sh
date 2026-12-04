#!/usr/bin/env bash
# Lädt die Landingpage per rsync (SSH) auf Hetzner hoch.
# Benötigt: HETZNER_HOST, HETZNER_USER, HETZNER_PATH (Zielordner, z. B. public_html/lp-99 oder /var/www/landingpage)
# Optional: HETZNER_PORT (Standard 22; Hetzner Webhosting nutzt Port 222)
set -euo pipefail
: "${HETZNER_HOST:?HETZNER_HOST fehlt}" "${HETZNER_USER:?HETZNER_USER fehlt}" "${HETZNER_PATH:?HETZNER_PATH fehlt}"
PORT="${HETZNER_PORT:-22}"
SRC="$(cd "$(dirname "$0")/../landingpage" && pwd)/"

rsync -avz --delete --exclude 'README.md' \
  -e "ssh -p ${PORT}" \
  "$SRC" "${HETZNER_USER}@${HETZNER_HOST}:${HETZNER_PATH%/}/"

echo "Deployment abgeschlossen: ${HETZNER_HOST}:${HETZNER_PATH}"
