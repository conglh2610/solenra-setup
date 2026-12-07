#!/usr/bin/env bash
# SOL-059 | Remotion | P1 | Ubuntu
# Acceptance: Render MP4 thử
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Linux ]] || { echo "Wrong operating system"; exit 1; }
cd ~/solenra/experiments
npx create-video@latest
