#!/bin/bash
cd ~/syspet
mkdir -p data
# web/data must point to THIS user's data folder (it was hardcoded to /home/hadeer)
ln -sfn ~/syspet/data ~/syspet/web/data
./collector/collector.sh &
./brain/brain.sh &
./guard/guard.sh &
echo "Running on http://localhost:8088"
busybox httpd -f -p 8088 -h ~/syspet/web
