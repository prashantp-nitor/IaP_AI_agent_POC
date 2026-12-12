#!/usr/bin/env bash
set -euo pipefail

# Generated VM host bootstrap script (Step 1: generated only, not executed here).
# Configures deployment workspace directories, Docker log rotation, and firewall basics.

APP_DIR="/opt/daas/docker-compose"
sudo mkdir -p "$APP_DIR"
sudo chown -R "${USER}:${USER}" "$APP_DIR"
chmod 750 "$APP_DIR"

if ! getent group docker >/dev/null 2>&1; then
  sudo groupadd docker
fi
sudo usermod -aG docker "${USER}" || true

# Configure Docker json-file log rotation cleanly via apt daemon config
sudo mkdir -p /etc/docker
if [ ! -f /etc/docker/daemon.json ]; then
  sudo tee /etc/docker/daemon.json >/dev/null <<'EOF'
{
  "log-driver": "json-file",
  "log-opts": {
    "max-size": "20m",
    "max-file": "5"
  }
}
EOF
fi

if command -v ufw >/dev/null 2>&1; then
  sudo ufw allow 22/tcp

fi

echo "Host bootstrap preparation complete for docker-compose."