
#!/bin/bash

# Author: Ritam Srivastava
# Roll Number: 2601010112
# Purpose: Generate a System Information Report

echo "================================================"
echo "          SYSTEM INFORMATION REPORT"
echo "================================================"

echo "Name: Ritam Srivastava"
echo "Roll Number: 2601010112"
echo "Date: $(date)"
echo ""

# CPU Information
echo "--------------- CPU INFORMATION ---------------"

CPU_MODEL=$(lscpu | awk -F: '/Model name:/ {
    sub(/^[ \t]+/, "", $2)
    print $2
    exit
}')

CPU_CORES=$(lscpu | awk -F: '
/Core(s) per socket/ {
    cores=$2
    gsub(/[ \t]/, "", cores)
}
/Socket(s)/ {
    sockets=$2
    gsub(/[ \t]/, "", sockets)
}
END {
    print cores * sockets
}')

echo "CPU Model: $CPU_MODEL"
echo "Number of Cores: $CPU_CORES"
echo ""

# Memory Information
echo "-------------- MEMORY INFORMATION -------------"

free -h | awk '/^Mem:/ {
    print "Total Memory: " $2
    print "Used Memory: " $3
}'

echo ""

# Top 3 Processes by CPU Usage
echo "----------- TOP 3 CPU PROCESSES ---------------"

ps aux --sort=-%cpu | head -n 4

echo ""
echo "================================================"
echo "Report generated successfully."
echo "================================================"
