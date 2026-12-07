#!/usr/bin/env bash
# SOL-045 | Docker Engine & Compose | P1 | Ubuntu
# Acceptance: Nếu package thiếu, dùng repo Docker chính thức
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Linux ]] || { echo "Wrong operating system"; exit 1; }
sudo apt update
sudo apt install docker.io docker-compose-v2
sudo systemctl enable --now docker
sudo docker run --rm hello-world
sudo docker compose version
