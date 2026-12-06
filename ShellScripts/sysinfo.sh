#!/bin/bash
# Author: Anupam Kumar
# Roll Number: 2601010304
# Purpose: Display system information report

REPORT="$HOME/DeveloperPortfolio-Git/ShellScripts/sysinfo_report.txt"

{
    echo "=================================="
    echo "       SYSTEM INFORMATION"
    echo "=================================="
    echo "Name: Anupam Kumar"
    echo "Roll Number: 2601010304"
    echo "Date: $(date)"
    echo ""
    echo "CPU Information:"
    lscpu | grep "Model name"
    echo ""
    echo "Memory Information:"
    free -h | awk '/Mem:/ {print "Total Memory: "$2 "\nUsed Memory: "$3}'
    echo ""
    echo "Top 3 CPU Processes:"
    ps aux --sort=-%cpu | head -4
    echo "=================================="
} > "$REPORT"

echo "Report saved successfully: $REPORT"
cat "$REPORT"
echo "Report generated successfully."
