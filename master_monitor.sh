#!/bin/bash

echo "===== SYSTEM MONITORING STARTED ====="

bash ~/system_monitor/disk_monitor.sh

echo ""

bash ~/system_monitor/process_monitor.sh

echo ""

bash ~/system_monitor/log_monitor.sh

echo ""

bash ~/system_monitor/backup.sh

echo ""

echo "===== TASK COMPLETED ====="
