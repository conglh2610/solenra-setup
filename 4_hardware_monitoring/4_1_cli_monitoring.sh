#!/usr/bin/env bash
# SOL-028 | CLI tools | P1 | Ubuntu
# Acceptance: sensors; btop; nvtop hoạt động
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Linux ]] || { echo "Wrong operating system"; exit 1; }
sudo apt install lm-sensors btop htop nvtop smartmontools nvme-cli sysstat stress-ng
