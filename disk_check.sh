#!/bin/bash
THRESHOLD=80
LOGFILE="/var/log/disk_monitor.log"
TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')


USAGE=$(df -h / | awk 'NR==2 {PRINT $5}'| sed 's/%//')
if [ "$USAGE" -gt "$THRESHOLD" ]; then
	echo "$TIMESTAMP | disk usage is critical $USAGE" >> $LOGFILE
else
	echo "$TIMESTAMP | disk usage is normal $USAGE" >> $LOGFILE
fi
