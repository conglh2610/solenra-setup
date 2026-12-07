#!/usr/bin/env bash
# SOL-062 | Portainer | P2 | Ubuntu
# Acceptance: Docker socket quyền cao; tạo admin
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Linux ]] || { echo "Wrong operating system"; exit 1; }
read -rp "Review impact and prerequisites. Type YES to proceed: " confirm
[[ "$confirm" == YES ]] || exit 1
sudo docker volume create portainer_data
sudo docker run -d --name portainer --restart unless-stopped -p 127.0.0.1:9443:9443 -v /var/run/docker.sock:/var/run/docker.sock -v portainer_data:/data portainer/portainer-ce:lts
