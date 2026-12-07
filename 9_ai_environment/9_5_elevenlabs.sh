#!/usr/bin/env bash
# SOL-056 | ElevenLabs SDK | P2 | Ubuntu
# Acceptance: API key trong .env không commit; optional
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Linux ]] || { echo "Wrong operating system"; exit 1; }
cd ~/solenra/experiments
uv init elevenlabs-lab --python 3.12
cd elevenlabs-lab
uv add elevenlabs python-dotenv
