#!/usr/bin/env bash
# SOL-027 | Golden Gate wallpaper | P2 | Ubuntu GUI
# Acceptance: Ảnh đã tải và hiển thị
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Linux ]] || { echo "Wrong operating system"; exit 1; }
[[ -n "${DISPLAY:-}${WAYLAND_DISPLAY:-}" ]] || { echo "Run in Ubuntu Desktop terminal"; exit 1; }
[[ -f "$HOME/Pictures/golden-gate.jpg" ]] || { echo "Save your chosen wallpaper to ~/Pictures/golden-gate.jpg first"; exit 1; }
gsettings set org.gnome.desktop.background picture-uri "file://$HOME/Pictures/golden-gate.jpg"
gsettings set org.gnome.desktop.background picture-uri-dark "file://$HOME/Pictures/golden-gate.jpg"
