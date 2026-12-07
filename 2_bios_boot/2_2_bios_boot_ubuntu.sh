#!/usr/bin/env bash
# SOL-015 | BIOS boot Ubuntu | P0 | Tại nhà
# Acceptance: UEFI Boot Option #1 Ubuntu; #2 Windows
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Linux ]] || { echo "Wrong operating system"; exit 1; }
read -rp "Are you physically at the Ubuntu PC? Type LOCAL: " confirm
[[ "$confirm" == LOCAL ]] || exit 1
sudo efibootmgr -v
echo "In UEFI: choose Ubuntu first, Windows Boot Manager second. No automatic firmware changes."
