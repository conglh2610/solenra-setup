#!/usr/bin/env bash
# SOL-066 | NanoKVM evaluation | P2 | Tại nhà
# Acceptance: Đánh giá KVM độc lập OS, bảo mật và chi phí
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Linux ]] || { echo "Wrong operating system"; exit 1; }
read -rp "Are you physically at the Ubuntu PC? Type LOCAL: " confirm
[[ "$confirm" == LOCAL ]] || exit 1
echo "Evaluate NanoKVM or PiKVM: independent power/network, BIOS access, firmware updates, authentication, no public port forwarding."
