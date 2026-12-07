#!/usr/bin/env bash
# SOL-032 | Netdata | P1 | Ubuntu
# Acceptance: Bind localhost theo Config; tunnel port 19999
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Linux ]] || { echo "Wrong operating system"; exit 1; }
read -rp "Review impact and prerequisites. Type YES to proceed: " confirm
[[ "$confirm" == YES ]] || exit 1
tmp=$(mktemp)
curl -fsSL https://get.netdata.cloud/kickstart.sh -o "$tmp"
less "$tmp"
read -rp "Install reviewed script? Type YES: " answer
[[ "$answer" == YES ]]
sh "$tmp" --stable-channel
rm -f "$tmp"
echo "Set [web] bind to = 127.0.0.1 in netdata.conf before allowing access"
sudo nano /etc/netdata/netdata.conf
sudo systemctl restart netdata
