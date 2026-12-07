#!/usr/bin/env bash
# SOL-010 | Disable SSH password | P0 | Tại nhà
# Acceptance: Giữ phiên cũ; test phiên mới; xem Config
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Linux ]] || { echo "Wrong operating system"; exit 1; }
read -rp "Are you physically at the Ubuntu PC? Type LOCAL: " confirm
[[ "$confirm" == LOCAL ]] || exit 1
read -rp "Review impact and prerequisites. Type YES to proceed: " confirm
[[ "$confirm" == YES ]] || exit 1
echo "Keep an existing SSH session open. Verify key login in another terminal first."
[[ ! -e /etc/ssh/sshd_config.d/00-solenra.conf ]] || { echo "Config exists; edit manually"; exit 1; }
sudo install -m 644 "$ROOT/config/sshd.conf" /etc/ssh/sshd_config.d/00-solenra.conf
sudo sshd -t || { sudo rm /etc/ssh/sshd_config.d/00-solenra.conf; exit 1; }
sudo sshd -T | grep -E "passwordauthentication|pubkeyauthentication|kbdinteractiveauthentication|permitrootlogin"
sudo systemctl reload ssh
echo "Test new SSH session. Rollback: sudo rm /etc/ssh/sshd_config.d/00-solenra.conf; sudo systemctl reload ssh"
