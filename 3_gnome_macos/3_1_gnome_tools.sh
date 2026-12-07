#!/usr/bin/env bash
# SOL-021 | GNOME tools | P2 | Ubuntu GUI
# Acceptance: Kiểm tra tương thích extension
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Linux ]] || { echo "Wrong operating system"; exit 1; }
[[ -n "${DISPLAY:-}${WAYLAND_DISPLAY:-}" ]] || { echo "Run in Ubuntu Desktop terminal"; exit 1; }
sudo apt install gnome-tweaks gnome-shell-extension-manager gnome-shell-extensions git curl
gnome-shell --version
