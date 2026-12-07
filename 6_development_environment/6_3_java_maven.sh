#!/usr/bin/env bash
# SOL-039 | Java 25 & Maven | P1 | Ubuntu
# Acceptance: Khớp JDK của project
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(uname -s)" == Linux ]] || { echo "Wrong operating system"; exit 1; }
apt-cache policy openjdk-25-jdk
sudo apt install openjdk-25-jdk maven
java -version
mvn -version
