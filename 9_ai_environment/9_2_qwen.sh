#!/usr/bin/env bash
# SOL-053 | Qwen planning | P1 | Ubuntu
# Acceptance: Xác nhận tag và VRAM trước tải
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Linux ]] || { echo "Wrong operating system"; exit 1; }
ollama pull qwen3.5:9b
ollama run qwen3.5:9b
