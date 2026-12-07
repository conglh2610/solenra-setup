#!/usr/bin/env bash
# SOL-068 | End-to-end test | P1 | Ubuntu
# Acceptance: Test script → TTS → image/video → render
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Linux ]] || { echo "Wrong operating system"; exit 1; }
ollama ps
nvidia-smi
sudo docker ps
systemctl --failed
