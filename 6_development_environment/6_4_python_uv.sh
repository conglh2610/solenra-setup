#!/usr/bin/env bash
# SOL-040 | Python & uv | P1 | Ubuntu
# Acceptance: uv --version; không thay Python hệ thống
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Linux ]] || { echo "Wrong operating system"; exit 1; }
tmp=$(mktemp)
curl -LsSf https://astral.sh/uv/install.sh -o "$tmp"
less "$tmp"
read -rp "Run installer? Type YES: " answer
[[ "$answer" == YES ]]
sh "$tmp"
rm -f "$tmp"
export PATH="$HOME/.local/bin:$PATH"
uv python install 3.12
uv --version
