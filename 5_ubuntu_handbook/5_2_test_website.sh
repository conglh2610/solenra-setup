#!/usr/bin/env bash
# SOL-034 | Test static website | P2 | Ubuntu
# Acceptance: Web mở qua tunnel 8080
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Linux ]] || { echo "Wrong operating system"; exit 1; }
cd ~/solenra/apps/ubuntu-handbook
python3 -m http.server 8080 --bind 127.0.0.1
