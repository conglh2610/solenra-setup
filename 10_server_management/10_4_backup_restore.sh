#!/usr/bin/env bash
# SOL-065 | Backup & restore | P1 | Ubuntu
# Acceptance: Bổ sung backup ổ ngoài; test restore
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Linux ]] || { echo "Wrong operating system"; exit 1; }
sudo apt install rsync restic
mkdir -p ~/solenra/backups/projects
rsync -avh ~/solenra/projects/ ~/solenra/backups/projects/
