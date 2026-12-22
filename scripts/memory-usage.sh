
#!/bin/bash

echo "================================="
echo "      MEMORY USAGE REPORT"
echo "================================="

echo ""
echo "System Memory Information:"
free -h

echo ""
echo "Checking RAM Usage..."

TOTAL_MEM=$(free | awk '/Mem:/ {print $2}')
AVAILABLE_MEM=$(free | awk '/Mem:/ {print $7}')

USED_PERCENT=$(( (TOTAL_MEM - AVAILABLE_MEM) * 100 / TOTAL_MEM ))

echo "RAM Usage: ${USED_PERCENT}%"

if [ "$USED_PERCENT" -ge 80 ]; then
    echo "WARNING: RAM usage is above 80%!"
else
    echo "STATUS: Memory usage is healthy."
fi

echo ""
echo "Swap Information:"
free -h | grep Swap

echo ""
echo "Memory monitoring completed!"
echo "================================="

