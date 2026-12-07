#!/usr/bin/env bash
# SOL-044 | VS Code Desktop (optional) | P2 | Ubuntu GUI
# Acceptance: Chỉ cần nếu dùng GUI tại máy
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Linux ]] || { echo "Wrong operating system"; exit 1; }
[[ -n "${DISPLAY:-}${WAYLAND_DISPLAY:-}" ]] || { echo "Run in Ubuntu Desktop terminal"; exit 1; }
sudo snap install code --classic
