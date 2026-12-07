#!/usr/bin/env bash
# SOL-020 | Kiểm thử cold boot | P0 | Tại nhà
# Acceptance: Bật lại trực tiếp; SSH thành công; không cắt điện máy đang chạy
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Linux ]] || { echo "Wrong operating system"; exit 1; }
read -rp "Are you physically at the Ubuntu PC? Type LOCAL: " confirm
[[ "$confirm" == LOCAL ]] || exit 1
read -rp "Physically present and all work saved? Type POWEROFF: " answer
[[ "$answer" == POWEROFF ]]
sudo poweroff
