#!/usr/bin/env bash
# SOL-031 | Astra Monitor | P2 | Ubuntu GUI
# Acceptance: Extension tương thích GNOME, top bar hiển thị metrics
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Linux ]] || { echo "Wrong operating system"; exit 1; }
[[ -n "${DISPLAY:-}${WAYLAND_DISPLAY:-}" ]] || { echo "Run in Ubuntu Desktop terminal"; exit 1; }
extension-manager
