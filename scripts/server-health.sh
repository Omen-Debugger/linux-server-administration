
#!/bin/bash

echo "================================="
echo "       SERVER HEALTH REPORT"
echo "================================="

echo ""
echo "Hostname: $(hostname)"
echo "Uptime: $(uptime -p)"

echo ""
echo "Disk Usage:"

DISK_USAGE=$(df / | awk 'NR==2 {print $5}' | tr -d '%')
echo "Root Disk Usage: ${DISK_USAGE}%"

if [ "$DISK_USAGE" -ge 80 ]; then
    echo "DISK STATUS: WARNING"
else
    echo "DISK STATUS: HEALTHY"
fi

echo ""
echo "Memory Usage:"

TOTAL_MEM=$(free | awk '/Mem:/ {print $2}')
AVAILABLE_MEM=$(free | awk '/Mem:/ {print $7}')
USED_PERCENT=$(( (TOTAL_MEM - AVAILABLE_MEM) * 100 / TOTAL_MEM ))

echo "RAM Usage: ${USED_PERCENT}%"

if [ "$USED_PERCENT" -ge 80 ]; then
    echo "MEMORY STATUS: WARNING"
else
    echo "MEMORY STATUS: HEALTHY"
fi

echo ""
echo "================================="
echo "       HEALTH CHECK COMPLETE"
echo "================================="
