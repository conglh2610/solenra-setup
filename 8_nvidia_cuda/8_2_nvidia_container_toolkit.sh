#!/usr/bin/env bash
# SOL-049 | NVIDIA Container Toolkit | P1 | Ubuntu
# Acceptance: Thêm repo NVIDIA theo tài liệu chính thức trước
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Linux ]] || { echo "Wrong operating system"; exit 1; }
read -rp "Review impact and prerequisites. Type YES to proceed: " confirm
[[ "$confirm" == YES ]] || exit 1
echo "First configure official NVIDIA APT repository: https://docs.nvidia.com/datacenter/cloud-native/container-toolkit/latest/install-guide.html"
read -rp "Repo configured and Docker restart safe? Type YES: " answer
[[ "$answer" == YES ]]
sudo apt update
sudo apt install nvidia-container-toolkit
sudo nvidia-ctk runtime configure --runtime=docker
sudo systemctl restart docker
