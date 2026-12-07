#!/usr/bin/env bash
# SOL-035 | Deploy Nginx | P2 | Ubuntu
# Acceptance: Cấu hình localhost 8080; xem Config
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Linux ]] || { echo "Wrong operating system"; exit 1; }
sudo apt install nginx
sudo mkdir -p /var/www/ubuntu-handbook
sudo cp -r ~/solenra/apps/ubuntu-handbook/. /var/www/ubuntu-handbook/
sudo install -m 644 "$ROOT/config/nginx.conf" /etc/nginx/sites-available/ubuntu-handbook
sudo ln -sfn /etc/nginx/sites-available/ubuntu-handbook /etc/nginx/sites-enabled/ubuntu-handbook
sudo nginx -t
sudo systemctl enable --now nginx
sudo systemctl reload nginx
