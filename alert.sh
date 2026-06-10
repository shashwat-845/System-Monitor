#!/bin/bash

LOG="/home/sam/system_monitor/alerts.log"

ERRORS=$(grep -i "error" /var/log/syslog | tail -5)

if [ ! -z "$ERRORS" ]; then
    echo "$(date): Errors detected" >> $LOG
    notify-send "System Error Alert" "Errors found in syslog"
fi
