#!/bin/bash

THRESHOLD=20

while true
do
    CPU=$(top -bn1 | grep "%Cpu" | awk '{print 100 - $8}')

    CPU_INT=${CPU%.*}

    clear
    echo "CPU Usage: $CPU_INT%"

    if [ "$CPU_INT" -gt "$THRESHOLD" ]; then
        echo ""
        echo "=============================="
        echo "⚠ HIGH CPU USAGE ALERT ⚠"
        echo "Current CPU: $CPU_INT%"
        echo "=============================="
        printf '\a'
    fi

    sleep 2
done
