#!/usr/bin/env bash
# SOL-041 | Node LTS & pnpm | P1 | Ubuntu
# Acceptance: node -v; pnpm -v; thêm NVM vào bashrc
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Linux ]] || { echo "Wrong operating system"; exit 1; }
git clone https://github.com/nvm-sh/nvm.git ~/.nvm
cd ~/.nvm
git checkout "$(git describe --abbrev=0 --tags)"
source ~/.nvm/nvm.sh
nvm install --lts
npm install -g pnpm
