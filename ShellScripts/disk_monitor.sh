
#!/bin/bash

# Disk Usage Monitoring Script

echo "================================"
echo "       DISK SPACE MONITOR"
echo "================================"

# Get disk usage percentage of root filesystem
USAGE=$(df / | awk 'NR==2 {print $5}' | tr -d '%')

echo ""
echo "Current Disk Usage: ${USAGE}%"

# Check disk usage
if [ "$USAGE" -ge 80 ]; then
    echo "WARNING: Disk space is running low!"
else
    echo "STATUS: Disk space is healthy."
fi

echo ""
echo "Detailed Disk Information:"
df -h /

echo ""
echo "================================"
