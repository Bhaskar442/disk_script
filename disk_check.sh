#!/bin/bash
THRESHOLD=80

USAGE=$(df -h / | awk 'NR==2 {PRINT $5}'| sed 's/%//')
if [ "$USAGE" -gt "$THRESHOLD" ]; then
	echo "disk usage is critical $USAGE"
else
	echo "disk usage is normal $USAGE"
fi
