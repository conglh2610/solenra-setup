#!/usr/bin/env bash
# SOL-025 | Apply theme & window buttons | P2 | Ubuntu GUI
# Acceptance: Giao diện macOS; chọn đúng tên theme
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Linux ]] || { echo "Wrong operating system"; exit 1; }
[[ -n "${DISPLAY:-}${WAYLAND_DISPLAY:-}" ]] || { echo "Run in Ubuntu Desktop terminal"; exit 1; }
gnome-tweaks
gsettings set org.gnome.desktop.wm.preferences button-layout 'close,minimize,maximize:'
