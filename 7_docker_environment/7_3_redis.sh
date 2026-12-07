#!/usr/bin/env bash
# SOL-047 | Redis | P2 | Ubuntu
# Acceptance: Container healthy; localhost only
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Linux ]] || { echo "Wrong operating system"; exit 1; }
sudo docker run -d --name solenra-redis --restart unless-stopped -p 127.0.0.1:6379:6379 -v solenra-redis:/data redis:7 redis-server --appendonly yes
