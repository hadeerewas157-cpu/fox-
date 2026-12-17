#!/bin/bash
cd ~/syspet
./collector/collector.sh &
./brain/brain.sh &
./guard/guard.sh &
echo "Running on http://localhost:8088"
busybox httpd -f -p 8088 -h ~/syspet/web
