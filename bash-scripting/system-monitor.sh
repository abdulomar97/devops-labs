#!/bin/bash

# Create a timestamped log filename
timestamp=$(date +%Y-%m-%d_%H-%M-%S)
logfile="system-monitor_$timestamp.log"

{
    echo "System Monitoring Report"
    echo "Date: $(date)"

    # Display CPU usage
    echo ""
    echo "CPU Usage:"
    top -bn2 -d 1 | grep "Cpu(s)" | tail -n 1

    # Display memory usage
    echo ""
    echo "Memory Usage:"
    free -h

    # Display disk usage
    echo ""
    echo "Disk Usage:"
    df -h

    # Display top 5 processes by memory
    echo ""
    echo "Top 5 Processes by Memory:"
    ps aux --sort=-%mem | head -n 6

} | tee "$logfile"

echo "Report saved to $logfile"
