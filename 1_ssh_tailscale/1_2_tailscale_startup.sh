#!/usr/bin/env bash
# SOL-002 | Tailscale startup | P0 | Ubuntu
# Acceptance: Service enabled và online
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Linux ]] || { echo "Wrong operating system"; exit 1; }
sudo systemctl enable --now tailscaled
tailscale status
