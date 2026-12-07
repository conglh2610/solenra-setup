#!/usr/bin/env bash
# SOL-048 | NVIDIA driver | P1 | Tại nhà
# Acceptance: GPU đã lắp; reboot tại nhà; nvidia-smi
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Linux ]] || { echo "Wrong operating system"; exit 1; }
read -rp "Are you physically at the Ubuntu PC? Type LOCAL: " confirm
[[ "$confirm" == LOCAL ]] || exit 1
read -rp "Review impact and prerequisites. Type YES to proceed: " confirm
[[ "$confirm" == YES ]] || exit 1
lspci | grep -Ei 'VGA|3D|NVIDIA'
ubuntu-drivers devices
sudo ubuntu-drivers install
