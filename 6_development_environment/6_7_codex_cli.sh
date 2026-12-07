#!/usr/bin/env bash
# SOL-043 | Codex CLI | P1 | Ubuntu
# Acceptance: Login và test repo
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Linux ]] || { echo "Wrong operating system"; exit 1; }
npm install -g @openai/codex
codex --version
