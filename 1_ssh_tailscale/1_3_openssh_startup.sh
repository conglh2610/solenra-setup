#!/usr/bin/env bash
# SOL-003 | OpenSSH startup | P0 | Ubuntu
# Acceptance: Port 22 listening
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Linux ]] || { echo "Wrong operating system"; exit 1; }
sudo apt install openssh-server
sudo systemctl enable --now ssh.socket
