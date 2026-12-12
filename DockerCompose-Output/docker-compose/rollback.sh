#!/usr/bin/env bash
set -euo pipefail

# Generated Docker Compose rollback script (Step 1).
# Usage: ./rollback.sh <previous_pinned_image_tag>

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

TARGET_TAG="${1:-}"
if [ -z "$TARGET_TAG" ] || [ "$TARGET_TAG" = "latest" ]; then
  echo "Error: provide a previous pinned non-latest image tag (e.g. ./rollback.sh sha-abc12345)." >&2
  exit 1
fi

if [ ! -f ".env.secrets" ]; then
  echo "Error: .env.secrets not found on VM host. Run deploy.sh or stage secrets first." >&2
  exit 1
fi

export IMAGE_TAG="$TARGET_TAG"
echo "Rolling back docker-compose to image tag ${IMAGE_TAG}..."
docker compose -f docker-compose.yml --env-file .env --env-file .env.secrets pull
docker compose -f docker-compose.yml --env-file .env --env-file .env.secrets up -d --remove-orphans
docker compose -f docker-compose.yml ps