#!/usr/bin/env bash
# SOL-022 | WhiteSur GTK | P2 | Ubuntu GUI
# Acceptance: Theme xuất hiện trong Tweaks; kiểm tra script trước chạy
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Linux ]] || { echo "Wrong operating system"; exit 1; }
[[ -n "${DISPLAY:-}${WAYLAND_DISPLAY:-}" ]] || { echo "Run in Ubuntu Desktop terminal"; exit 1; }
git clone https://github.com/vinceliuice/WhiteSur-gtk-theme.git ~/WhiteSur-gtk-theme
cd ~/WhiteSur-gtk-theme
less ./install.sh
read -rp "Run reviewed installer? Type YES: " answer
[[ "$answer" == YES ]]
./install.sh
