#!/usr/bin/env bash
set -euo pipefail

URL="http://127.0.0.1:3000"

if ! command -v docker >/dev/null 2>&1; then
  echo "[!] Docker is not installed or not in PATH."
  exit 1
fi

echo "[*] Docker version:"
docker --version

echo
echo "[*] Compose services:"
docker compose ps

echo
echo "[*] Checking local Juice Shop endpoint: ${URL}"
if curl --fail --silent --show-error --output /dev/null "${URL}"; then
  echo "[+] Local Juice Shop endpoint is responding."
else
  echo "[!] Endpoint did not respond. Start it with: docker compose up -d"
  exit 1
fi
