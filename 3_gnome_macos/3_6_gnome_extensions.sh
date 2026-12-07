#!/usr/bin/env bash
# SOL-026 | GNOME extensions & dock | P2 | Ubuntu GUI
# Acceptance: User Themes, Dash to Dock hoặc Ubuntu Dock, Blur My Shell; tránh dock trùng
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Linux ]] || { echo "Wrong operating system"; exit 1; }
[[ -n "${DISPLAY:-}${WAYLAND_DISPLAY:-}" ]] || { echo "Run in Ubuntu Desktop terminal"; exit 1; }
extension-manager
