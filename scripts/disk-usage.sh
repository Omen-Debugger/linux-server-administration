
#!/bin/bash

echo "================================="
echo "       DISK USAGE REPORT"
echo "================================="

echo ""
echo "Filesystem Disk Usage:"
df -h

echo ""
echo "Checking Root Filesystem..."

DISK_USAGE=$(df / | awk 'NR==2 {print $5}' | tr -d '%')

echo "Root Disk Usage: ${DISK_USAGE}%"

if [ "$DISK_USAGE" -ge 80 ]; then
    echo "WARNING: Disk usage is above 80%!"
else
    echo "STATUS: Disk usage is healthy."
fi

echo ""
echo "Disk monitoring completed!"
echo "================================="

