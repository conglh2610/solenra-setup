#!/usr/bin/env bash
# SOL-063 | Cockpit | P2 | Ubuntu
# Acceptance: Bind localhost 9090; xem Config
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Linux ]] || { echo "Wrong operating system"; exit 1; }
read -rp "Review impact and prerequisites. Type YES to proceed: " confirm
[[ "$confirm" == YES ]] || exit 1
sudo apt install cockpit
sudo systemctl edit cockpit.socket
echo "Confirm drop-in binds only localhost (see config/cockpit.txt)."
sudo systemctl daemon-reload
sudo systemctl enable --now cockpit.socket
sudo systemctl restart cockpit.socket
sudo ss -lntp | grep :9090
