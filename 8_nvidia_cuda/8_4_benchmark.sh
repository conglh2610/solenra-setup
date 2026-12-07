#!/usr/bin/env bash
# SOL-051 | Benchmark GPU & CPU | P1 | Tại nhà
# Acceptance: Theo dõi nhiệt độ; dừng nếu bất thường
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Linux ]] || { echo "Wrong operating system"; exit 1; }
read -rp "Are you physically at the Ubuntu PC? Type LOCAL: " confirm
[[ "$confirm" == LOCAL ]] || exit 1
read -rp "Review impact and prerequisites. Type YES to proceed: " confirm
[[ "$confirm" == YES ]] || exit 1
nvidia-smi
nvtop
stress-ng --cpu 0 --timeout 60s --metrics-brief
