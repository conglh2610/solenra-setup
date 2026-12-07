#!/usr/bin/env bash
# SOL-009 | Verify key authentication | P0 | Mac
# Acceptance: Không yêu cầu mật khẩu Ubuntu
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Darwin ]] || { echo "Wrong operating system"; exit 1; }
ssh -o PreferredAuthentications=publickey -o IdentitiesOnly=yes solenra
