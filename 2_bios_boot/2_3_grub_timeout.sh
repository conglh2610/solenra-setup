#!/usr/bin/env bash
# SOL-016 | GRUB timeout 20s | P0 | Tại nhà
# Acceptance: Ubuntu mặc định sau 20 giây; xem Config
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Linux ]] || { echo "Wrong operating system"; exit 1; }
read -rp "Are you physically at the Ubuntu PC? Type LOCAL: " confirm
[[ "$confirm" == LOCAL ]] || exit 1
read -rp "Review impact and prerequisites. Type YES to proceed: " confirm
[[ "$confirm" == YES ]] || exit 1
sudo cp -an /etc/default/grub /etc/default/grub.solenra.bak
sudo grep -E "^menuentry " /boot/grub/grub.cfg
echo "Verify Ubuntu first. Set GRUB_DEFAULT=0, GRUB_TIMEOUT_STYLE=menu, GRUB_TIMEOUT=20."
sudo nano /etc/default/grub
sudo update-grub
sudo grub-editenv list
