#!/usr/bin/env bash
# SOL-014 | Chẩn đoán reboot lỗi | P0 | Tại nhà
# Acceptance: Ghi nhận màn hình BIOS/GRUB và nguyên nhân
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Linux ]] || { echo "Wrong operating system"; exit 1; }
read -rp "Are you physically at the Ubuntu PC? Type LOCAL: " confirm
[[ "$confirm" == LOCAL ]] || exit 1
journalctl --list-boots
sudo journalctl -b -1 -p err
sudo efibootmgr -v
