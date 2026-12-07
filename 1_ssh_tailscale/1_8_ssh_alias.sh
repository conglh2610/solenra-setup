#!/usr/bin/env bash
# SOL-008 | SSH alias | P0 | Mac
# Acceptance: ssh solenra hoạt động; xem Config
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Darwin ]] || { echo "Wrong operating system"; exit 1; }
mkdir -p ~/.ssh
chmod 700 ~/.ssh
${EDITOR:-nano} ~/.ssh/config
chmod 600 ~/.ssh/config
ssh-add --apple-use-keychain ~/.ssh/id_ed25519_solenra
ssh solenra
