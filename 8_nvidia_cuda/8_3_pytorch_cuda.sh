#!/usr/bin/env bash
# SOL-050 | PyTorch CUDA | P1 | Ubuntu
# Acceptance: Chọn wheel phù hợp driver; torch.cuda.is_available()
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Linux ]] || { echo "Wrong operating system"; exit 1; }
mkdir -p ~/solenra/experiments/pytorch-lab
cd ~/solenra/experiments/pytorch-lab
uv venv --python 3.12
echo "Choose CUDA wheel index at https://pytorch.org/get-started/locally/"
read -rp "PyTorch wheel index URL: " index
[[ "$index" == https://download.pytorch.org/whl/* ]]
uv pip install torch torchvision torchaudio --index-url "$index"
.venv/bin/python -c "import torch; print(torch.cuda.is_available())"
