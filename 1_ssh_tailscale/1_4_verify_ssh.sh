#!/usr/bin/env bash
# SOL-004 | Kiểm tra SSH | P0 | Mac
# Acceptance: Đăng nhập thành công
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Darwin ]] || { echo "Wrong operating system"; exit 1; }
tailscale ping 100.114.58.71
nc -vz 100.114.58.71 22
ssh cong-le@100.114.58.71
