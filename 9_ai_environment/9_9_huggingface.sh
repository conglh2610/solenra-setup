#!/usr/bin/env bash
# SOL-060 | Hugging Face CLI | P1 | Ubuntu
# Acceptance: hf auth login nếu cần
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Linux ]] || { echo "Wrong operating system"; exit 1; }
uv tool install huggingface_hub
hf --help
