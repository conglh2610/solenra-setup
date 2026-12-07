#!/usr/bin/env bash
# SOL-012 | GNOME RDP | P1 | Ubuntu GUI
# Acceptance: System > Remote Desktop; xác nhận port và ACL
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Linux ]] || { echo "Wrong operating system"; exit 1; }
[[ -n "${DISPLAY:-}${WAYLAND_DISPLAY:-}" ]] || { echo "Run in Ubuntu Desktop terminal"; exit 1; }
sudo apt install gnome-remote-desktop
gnome-control-center
