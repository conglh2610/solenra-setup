#!/usr/bin/env bash
# SOL-057 | ComfyUI | P1 | Ubuntu
# Acceptance: Cài torch CUDA phù hợp trước; tải checkpoint
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Linux ]] || { echo "Wrong operating system"; exit 1; }
mkdir -p ~/solenra/apps
cd ~/solenra/apps
[[ -d ComfyUI ]] || git clone https://github.com/Comfy-Org/ComfyUI.git
cd ComfyUI
uv venv --python 3.12
read -rp "Compatible PyTorch wheel index URL: " index
[[ "$index" == https://download.pytorch.org/whl/* ]]
uv pip install torch torchvision torchaudio --index-url "$index"
uv pip install -r requirements.txt
.venv/bin/python main.py --listen 127.0.0.1 --port 8188
