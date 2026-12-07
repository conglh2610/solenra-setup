#!/usr/bin/env bash
# SOL-029 | Sensors & RAM | P1 | Tại nhà
# Acceptance: Đọc nhiệt CPU và RAM nếu phần cứng hỗ trợ
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Linux ]] || { echo "Wrong operating system"; exit 1; }
read -rp "Are you physically at the Ubuntu PC? Type LOCAL: " confirm
[[ "$confirm" == LOCAL ]] || exit 1
sudo sensors-detect
sensors
sudo dmidecode --type memory
