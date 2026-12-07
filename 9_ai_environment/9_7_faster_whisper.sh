#!/usr/bin/env bash
# SOL-058 | Faster Whisper | P1 | Ubuntu
# Acceptance: Transcribe file audio thử
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Linux ]] || { echo "Wrong operating system"; exit 1; }
cd ~/solenra/experiments
uv init whisper-lab --python 3.12
cd whisper-lab
uv add faster-whisper
