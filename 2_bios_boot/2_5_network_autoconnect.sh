#!/usr/bin/env bash
# SOL-018 | Network autoconnect | P0 | Tại nhà
# Acceptance: Mạng online trước login; thay PROFILE_NAME
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Linux ]] || { echo "Wrong operating system"; exit 1; }
read -rp "Are you physically at the Ubuntu PC? Type LOCAL: " confirm
[[ "$confirm" == LOCAL ]] || exit 1
read -rp "Review impact and prerequisites. Type YES to proceed: " confirm
[[ "$confirm" == YES ]] || exit 1
nmcli connection show
read -rp "Exact network profile name: " profile
[[ -n "$profile" ]]
sudo nmcli connection modify "$profile" connection.autoconnect yes connection.permissions ""
nmcli connection show "$profile"
