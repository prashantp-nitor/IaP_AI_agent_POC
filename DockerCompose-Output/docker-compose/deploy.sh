#!/usr/bin/env bash
set -euo pipefail

# Generated Docker Compose VM deploy script (Step 1: generated only, not executed here).
# Installs Docker Engine + Compose plugin from Docker's official apt repository if missing,
# populates .env.secrets from the cloud secret store on the VM host, starts services, and waits for health.

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

COMPOSE_FILE="docker-compose.yml"
ENV_FILE=".env"
SECRETS_FILE=".env.secrets"

if ! command -v docker >/dev/null 2>&1 || ! docker compose version >/dev/null 2>&1; then
  echo "Installing Docker Engine and Docker Compose plugin from Docker official apt repo..."
  sudo apt-get update
  sudo apt-get install -y ca-certificates curl gnupg
  sudo install -m 0755 -d /etc/apt/keyrings
  sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
  sudo chmod a+r /etc/apt/keyrings/docker.asc
  . /etc/os-release
  echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu ${VERSION_CODENAME:-jammy} stable" | sudo tee /etc/apt/sources.list.d/docker.list >/dev/null
  sudo apt-get update
  sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
fi

echo "Verifying Docker Compose plugin..."
docker compose version

echo "Fetching runtime secrets from secret store into ${SECRETS_FILE}..."
touch "$SECRETS_FILE"
chmod 600 "$SECRETS_FILE"
{
  set +x
  : > "$SECRETS_FILE"


  if command -v az >/dev/null 2>&1 && [ -n "${AZURE_KEYVAULT_NAME:-}" ]; then
    VAL="$(az keyvault secret show --vault-name "$AZURE_KEYVAULT_NAME" --name "database-url" --query value -o tsv 2>/dev/null || true)"
    [ -n "$VAL" ] && printf '%s=%s\n' "DATABASE_URL" "$VAL" >> "$SECRETS_FILE"
  elif [ -n "${DATABASE_URL:-}" ]; then
    printf '%s=%s\n' "DATABASE_URL" "${DATABASE_URL}" >> "$SECRETS_FILE"
  fi



  if command -v az >/dev/null 2>&1 && [ -n "${AZURE_KEYVAULT_NAME:-}" ]; then
    VAL="$(az keyvault secret show --vault-name "$AZURE_KEYVAULT_NAME" --name "postgres-password" --query value -o tsv 2>/dev/null || true)"
    [ -n "$VAL" ] && printf '%s=%s\n' "POSTGRES_PASSWORD" "$VAL" >> "$SECRETS_FILE"
  elif [ -n "${POSTGRES_PASSWORD:-}" ]; then
    printf '%s=%s\n' "POSTGRES_PASSWORD" "${POSTGRES_PASSWORD}" >> "$SECRETS_FILE"
  fi


}


echo "Pulling Compose images..."
docker compose -f "$COMPOSE_FILE" --env-file "$ENV_FILE" --env-file "$SECRETS_FILE" pull


echo "Starting Compose stack..."
docker compose -f "$COMPOSE_FILE" --env-file "$ENV_FILE" --env-file "$SECRETS_FILE" up -d --remove-orphans

echo "Waiting for service health..."
ATTEMPTS=30
SLEEP_SEC=5
for ((i=1; i<=ATTEMPTS; i++)); do
  UNHEALTHY="$(docker compose -f "$COMPOSE_FILE" --env-file "$ENV_FILE" --env-file "$SECRETS_FILE" ps --format json 2>/dev/null | grep -E '"Health":"starting"|"Health":"unhealthy"|"State":"restarting"' || true)"
  if [ -z "$UNHEALTHY" ]; then
    echo "All Compose services are healthy/running."
    exit 0
  fi
  echo "Waiting for healthy containers (${i}/${ATTEMPTS})..."
  sleep "$SLEEP_SEC"
done

echo "Timed out waiting for Compose services to become healthy." >&2
docker compose -f "$COMPOSE_FILE" ps
exit 1