#!/usr/bin/env bash
# SOL-033 | Tạo static website | P2 | Ubuntu
# Acceptance: Có search, copy, shortcuts, recovery warnings
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Linux ]] || { echo "Wrong operating system"; exit 1; }
mkdir -p ~/solenra/apps/ubuntu-handbook
cp -rn "$ROOT/website/." ~/solenra/apps/ubuntu-handbook/
echo "Website copied; existing files preserved."
