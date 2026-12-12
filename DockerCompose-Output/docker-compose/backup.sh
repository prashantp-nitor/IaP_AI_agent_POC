#!/usr/bin/env bash
set -euo pipefail

# Generated container database backup script (Step 1).
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

BACKUP_DIR="${BACKUP_DIR:-./backups}"
mkdir -p "$BACKUP_DIR"
TIMESTAMP="$(date -u +%Y%m%dT%H%M%SZ)"

set -a
[ -f ".env" ] && . ./.env
[ -f ".env.secrets" ] && . ./.env.secrets
set +a

DB_CONTAINER="docker-compose-postgres"


OUT_FILE="${BACKUP_DIR}/appdb-${TIMESTAMP}.sql.gz"
docker exec "$DB_CONTAINER" pg_dump -U "${POSTGRES_USER:-pgadmin}" "${POSTGRES_DB:-appdb}" | gzip > "$OUT_FILE"


echo "Backup written to ${OUT_FILE}"