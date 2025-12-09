#!/usr/bin/env bash
set -euo pipefail

SRC="/opt/webapp/html"
TS=$(date +%F_%H%M%S)
ARCHIVE="/tmp/backup_${TS}.tar.gz"
DEST="/var/backups/webapp"

sudo mkdir -p "$DEST"

# crear archivo comprimido
sudo tar -czf "$ARCHIVE" -C "$(dirname "$SRC")" "$(basename "$SRC")"

# copiar a /var/backups
sudo cp "$ARCHIVE" "$DEST/"

# ejemplo de scp (localhost)
scp "$ARCHIVE" localhost:/tmp/ 2>/tmp/scp_error.txt
EXIT_CODE=$?

echo "Resultado SCP: $EXIT_CODE"
exit $EXIT_CODE
