#!/usr/bin/env bash
# SOL-038 | Workspace | P1 | Ubuntu
# Acceptance: tree -L 2 ~/solenra
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Linux ]] || { echo "Wrong operating system"; exit 1; }
mkdir -p ~/solenra/{projects,models,datasets,experiments,outputs,logs,backups,scripts,apps}
mkdir -p ~/solenra/outputs/{audio,image,video}
mkdir -p ~/solenra/models/{llm,tts,image,video,stt}
