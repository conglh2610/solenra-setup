#!/usr/bin/env bash
# SOL-061 | JupyterLab | P2 | Ubuntu
# Acceptance: Tunnel 8888; giữ token
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Linux ]] || { echo "Wrong operating system"; exit 1; }
cd ~/solenra/experiments
uv init jupyter-lab --python 3.12
cd jupyter-lab
uv add jupyterlab numpy pandas matplotlib
uv run jupyter lab --ip=127.0.0.1 --port=8888 --no-browser
