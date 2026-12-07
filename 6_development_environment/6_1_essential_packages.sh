#!/usr/bin/env bash
# SOL-037 | Essential packages | P1 | Ubuntu
# Acceptance: git, ffmpeg, python3 chạy
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Linux ]] || { echo "Wrong operating system"; exit 1; }
sudo apt update
sudo apt install git git-lfs curl wget zip unzip build-essential ca-certificates gnupg jq tree ripgrep fd-find tmux neovim ffmpeg imagemagick python3 python3-venv python3-pip libsndfile1 espeak-ng
git lfs install
