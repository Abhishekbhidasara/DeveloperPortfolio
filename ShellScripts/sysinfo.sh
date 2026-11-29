#!/bin/bash
# Author: Abhishek Bhidasara

NAME="Abhishek Bhidasara"
ROLL="2601660061"

echo "=============================================="
echo " Name: $NAME | Roll No: $ROLL | Date: $(date)"
echo "=============================================="
echo
echo "--- CPU ---"
echo "Model : $(lscpu | awk -F: '/Model name/ {gsub(/^ +/,"",$2); print $2}')"
echo "Cores : $(nproc)"
echo
echo "--- Memory ---"
free -h | awk '/^Mem:/ {print "Total: "$2"  Used: "$3}'
echo
echo "--- Top 3 Processes by CPU ---"
ps aux --sort=-%cpu | head -4
echo
echo "Report generated successfully."
