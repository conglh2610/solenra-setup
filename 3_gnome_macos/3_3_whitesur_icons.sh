#!/usr/bin/env bash
# SOL-023 | WhiteSur icons | P2 | Ubuntu GUI
# Acceptance: Icon theme hoạt động
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Linux ]] || { echo "Wrong operating system"; exit 1; }
[[ -n "${DISPLAY:-}${WAYLAND_DISPLAY:-}" ]] || { echo "Run in Ubuntu Desktop terminal"; exit 1; }
git clone https://github.com/vinceliuice/WhiteSur-icon-theme.git ~/WhiteSur-icon-theme
cd ~/WhiteSur-icon-theme
less ./install.sh
read -rp "Run reviewed installer? Type YES: " answer
[[ "$answer" == YES ]]
./install.sh
