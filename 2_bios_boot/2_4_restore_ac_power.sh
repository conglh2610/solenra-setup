#!/usr/bin/env bash
# SOL-017 | Restore after AC power loss | P1 | Tại nhà
# Acceptance: Tự bật sau khi có điện; kiểm thử an toàn
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Linux ]] || { echo "Wrong operating system"; exit 1; }
read -rp "Are you physically at the Ubuntu PC? Type LOCAL: " confirm
[[ "$confirm" == LOCAL ]] || exit 1
echo "UEFI: Restore after AC Power Loss -> Power On. Test only after clean shutdown; never cut power while running."
