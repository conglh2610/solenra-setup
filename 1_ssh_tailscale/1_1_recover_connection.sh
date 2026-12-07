#!/usr/bin/env bash
# SOL-001 | Khôi phục kết nối | P0 | Tại nhà
# Acceptance: SSH từ Mac hoạt động
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Linux ]] || { echo "Wrong operating system"; exit 1; }
read -rp "Are you physically at the Ubuntu PC? Type LOCAL: " confirm
[[ "$confirm" == LOCAL ]] || exit 1
ip -br addr
tailscale status
systemctl status tailscaled ssh.socket
