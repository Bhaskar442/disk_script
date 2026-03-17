#!/bin/bash
THRESHOLD=80
LOGFILE="/var/log/disk_monitor.log"

USAGE=$(df -h / | awk 'NR==2 {PRINT $5}'| sed 's/%//')
if [ "$USAGE" -gt "$THRESHOLD" ]; then
	echo "disk usage is critical $USAGE" >> $LOGFILE
else
	echo "disk usage is normal $USAGE" >> $LOGFILE
fi
