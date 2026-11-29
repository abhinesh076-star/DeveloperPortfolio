#!/bin/bash
# Author: Abhinesh Kumar Singh
# Purpose: Generate a system information report

STUDENT_NAME="Abhinesh Kumar Singh"
ROLL_NUMBER="2601730223"

echo "=========================================="
echo "       SYSTEM INFORMATION REPORT"
echo "=========================================="
echo "Student Name : $STUDENT_NAME"
echo "Roll Number  : $ROLL_NUMBER"
echo "Date         : $(date)"
echo

echo "--------------- CPU DETAILS -------------"
echo "CPU Model:"
grep -m 1 "model name" /proc/cpuinfo | cut -d ':' -f 2
echo "CPU Cores:"
lscpu | awk -F: '/^Core\(s\) per socket/ {gsub(/ /,"",$2); cores=$2} /^Socket\(s\)/ {gsub(/ /,"",$2); sockets=$2} END {print cores*sockets " physical cores"}'
echo

echo "------------- MEMORY DETAILS ------------"
free -h | awk '/Mem:/ {print "Total Memory: " $2 "\nUsed Memory: " $3}'
echo

echo "----------- TOP 3 CPU PROCESSES ----------"
ps -eo pid,comm,%cpu --sort=-%cpu | head -4
echo

echo "=========================================="
echo "Report generated successfully."
echo "=========================================="
