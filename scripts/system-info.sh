#!/bin/bash

echo "================================="
echo "       LINUX SYSTEM REPORT"
echo "================================="

echo "Hostname: $(hostname)"
echo "Username: $(whoami)"

echo "Operating System:"
grep '^PRETTY_NAME=' /etc/os-release | cut -d '"' -f 2

echo "Kernel Version: $(uname -r)"
echo "Architecture: $(uname -m)"
echo "CPU Model: $(lscpu | grep 'Model name:' | head -n 1 | cut -d ':' -f 2 | xargs)"
echo "CPU Cores: $(nproc)"
echo "Current Date: $(date)"

echo "================================="
echo "System information collected!"
