#!/bin/bash

CPU=$(top -bn1 | grep "Cpu(s)" | awk '{print int($2 + $4)}')

THRESHOLD=70

echo "CPU Usage: $CPU%"

if [ "$CPU" -gt "$THRESHOLD" ]; then
    echo "ALERT! CPU usage is above $THRESHOLD%"
    printf '\a'
fi
