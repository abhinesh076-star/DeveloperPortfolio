
#!/bin/bash

# System Information Automation Script

echo "================================"
echo "       SYSTEM INFORMATION"
echo "================================"

echo ""
echo "Current User:"
whoami

echo ""
echo "Hostname:"
hostname

echo ""
echo "Operating System:"
grep PRETTY_NAME /etc/os-release

echo ""
echo "Kernel Version:"
uname -r

echo ""
echo "CPU Information:"
lscpu | grep -E '^Model name|^CPU\(s\):'

echo ""
echo "Memory Information:"
free -h

echo ""
echo "Disk Usage:"
df -h /

echo ""
echo "================================"
echo "       REPORT COMPLETED"
echo "================================"
