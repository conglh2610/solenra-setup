#!/usr/bin/env bash
# SOL-055 | VieNeu-TTS | P1 | Ubuntu
# Acceptance: Chọn release v3 Turbo; test audio VN
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Linux ]] || { echo "Wrong operating system"; exit 1; }
cd ~/solenra/apps
git clone https://github.com/pnnbao97/VieNeu-TTS.git
cd VieNeu-TTS
uv sync
