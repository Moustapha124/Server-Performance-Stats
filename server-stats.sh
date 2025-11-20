#!/bin/bash

echo "===================================="
echo "     SERVER PERFORMANCE REPORT"
echo "===================================="
echo ""

### 1. CPU USAGE ###
echo " CPU Usage:"
cpu_idle=$(top -bn1 | grep "Cpu(s)" | awk '{print $8}' | cut -d',' -f1)
cpu_usage=$(echo "100 - $cpu_idle" | bc)
echo "Total CPU Usage: $cpu_usage%"
echo ""

### 2. MEMORY USAGE ###
echo " Memory Usage:"
total_mem=$(free -m | awk '/Mem:/ {print $2}')
used_mem=$(free -m | awk '/Mem:/ {print $3}')
free_mem=$(free -m | awk '/Mem:/ {print $4}')
mem_percent=$(echo "scale=2; $used_mem*100/$total_mem" | bc)

echo "Total: ${total_mem}MB"
echo "Used : ${used_mem}MB"
echo "Free : ${free_mem}MB"
echo "Usage: ${mem_percent}%"
echo ""

### 3. DISK USAGE ###
echo " Disk Usage:"
df -h --total | awk '/total/ {print "Total: "$2" | Used: "$3" | Free: "$4" | Usage: "$5}'
echo ""

### 4. TOP 5 PROCESSES BY CPU ###
echo " Top 5 Processes by CPU:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 6
echo ""

### 5. TOP 5 PROCESSES BY MEMORY ###
echo " Top 5 Processes by Memory:"
ps -eo pid,comm,%mem --sort=-%mem | head -n 6
echo ""

### STRETCH GOALS ###
echo "================= EXTRA INFO ================="
echo ""

# OS Version
echo " OS Version:"
cat /etc/os-release | grep PRETTY_NAME | cut -d= -f2 | tr -d '"'
echo ""

# Uptime
echo " Uptime:"
uptime -p
echo ""

# Load Average
echo " Load Average:"
uptime | awk -F'load average:' '{print $2}'
echo ""

# Logged in users
echo " Logged in users:"
who
echo ""

# Failed login attempts (requires /var/log/auth.log)
if [ -f /var/log/auth.log ]; then
    echo " Failed login attempts:"
    grep "Failed password" /var/log/auth.log | wc -l
else
    echo " Failed login attempts: Not available on this OS"
fi

echo ""
echo "============== END OF REPORT =============="
