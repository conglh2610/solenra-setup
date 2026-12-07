#!/usr/bin/env bash
# SOL-007 | Copy public key | P0 | Mac
# Acceptance: Public key vào authorized_keys
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Darwin ]] || { echo "Wrong operating system"; exit 1; }
ssh-copy-id -i ~/.ssh/id_ed25519_solenra.pub cong-le@100.114.58.71
