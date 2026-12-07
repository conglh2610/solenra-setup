#!/usr/bin/env bash
# SOL-067 | SSH tunnels | P1 | Mac
# Acceptance: Chỉ mở tunnel cho service đã cài
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Darwin ]] || { echo "Wrong operating system"; exit 1; }
ssh -N -L 3000:127.0.0.1:3000 -L 3001:127.0.0.1:3001 -L 8080:127.0.0.1:8080 -L 8188:127.0.0.1:8188 -L 8888:127.0.0.1:8888 -L 9090:127.0.0.1:9090 -L 9443:127.0.0.1:9443 -L 19999:127.0.0.1:19999 solenra
