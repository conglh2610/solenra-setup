#!/usr/bin/env bash
# SOL-019 | Kiểm thử reboot | P0 | Tại nhà
# Acceptance: SSH lại được trước khi login GUI; không bypass inhibitor
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Linux ]] || { echo "Wrong operating system"; exit 1; }
read -rp "Are you physically at the Ubuntu PC? Type LOCAL: " confirm
[[ "$confirm" == LOCAL ]] || exit 1
systemctl is-enabled tailscaled ssh.socket
systemd-inhibit --list
if sudo fuser /var/lib/dpkg/lock-frontend /var/lib/dpkg/lock; then echo "Package manager busy"; exit 1; fi
read -rp "Saved all work, Ubuntu default verified, no boot password, physically present? Type REBOOT: " answer
[[ "$answer" == REBOOT ]]
sudo reboot
