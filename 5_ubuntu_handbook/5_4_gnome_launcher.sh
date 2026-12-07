#!/usr/bin/env bash
# SOL-036 | GNOME launcher | P2 | Ubuntu GUI
# Acceptance: Icon ghim Dock; xem Config
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Linux ]] || { echo "Wrong operating system"; exit 1; }
[[ -n "${DISPLAY:-}${WAYLAND_DISPLAY:-}" ]] || { echo "Run in Ubuntu Desktop terminal"; exit 1; }
mkdir -p ~/.local/share/applications
install -m 644 "$ROOT/config/ubuntu-handbook.desktop" ~/.local/share/applications/ubuntu-handbook.desktop
gtk-launch ubuntu-handbook
