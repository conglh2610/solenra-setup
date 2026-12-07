#!/usr/bin/env bash
# SOL-011 | VS Code Remote SSH | P1 | Mac
# Acceptance: Mở workspace remote
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Darwin ]] || { echo "Wrong operating system"; exit 1; }
code --install-extension ms-vscode-remote.remote-ssh
code --remote ssh-remote+solenra /home/cong-le
