#!/usr/bin/env bash
# SOL-046 | PostgreSQL | P2 | Ubuntu
# Acceptance: Chỉ khi project cần; mật khẩu riêng và bind localhost
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Linux ]] || { echo "Wrong operating system"; exit 1; }
read -rsp "PostgreSQL password: " POSTGRES_PASSWORD; echo
[[ -n "$POSTGRES_PASSWORD" ]]
export POSTGRES_PASSWORD
sudo --preserve-env=POSTGRES_PASSWORD docker run -d --name solenra-postgres --restart unless-stopped -e POSTGRES_USER=solenra -e POSTGRES_DB=solenra -e POSTGRES_PASSWORD -p 127.0.0.1:5432:5432 -v solenra-postgres:/var/lib/postgresql/data postgres:17
unset POSTGRES_PASSWORD
