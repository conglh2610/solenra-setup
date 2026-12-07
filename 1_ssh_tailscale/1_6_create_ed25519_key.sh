#!/usr/bin/env bash
# SOL-006 | Tạo Ed25519 key | P0 | Mac
# Acceptance: Key riêng có passphrase; không ghi đè key cũ
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Darwin ]] || { echo "Wrong operating system"; exit 1; }
mkdir -p ~/.ssh
chmod 700 ~/.ssh
[[ ! -e ~/.ssh/id_ed25519_solenra && ! -e ~/.ssh/id_ed25519_solenra.pub ]] || { echo "Key exists; stop"; exit 1; }
ssh-keygen -t ed25519 -C solenra-server -f ~/.ssh/id_ed25519_solenra
