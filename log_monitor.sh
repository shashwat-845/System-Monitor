#!/bin/bash

LOG_FILE="/var/log/syslog"

echo "Checking logs for errors..."

grep -i "error" $LOG_FILE | tail -10
