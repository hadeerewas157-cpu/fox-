#!/bin/bash
mkdir -p ~/syspet/data

# repeat every 5 seconds so the page keeps changing
while true; do

cpu=$(top -bn1 | grep "Cpu(s)" | awk '{print int(100 - $8)}')
mem=$(free | awk '/Mem:/ {print int($3/$2 * 100)}')
disk=$(df / | awk 'NR==2 {print int($5)}')
zombies=$(ps aux | awk '$8=="Z"' | wc -l)

mood="Happy"
msg="I feel great!"
color="#4ade80"

if [ "$cpu" -lt 10 ]; then
  mood="Sleeping"
  msg="Zzz... system is quiet"
  color="#94a3b8"
elif [ "$cpu" -ge 70 ]; then
  mood="Tired"
  msg="CPU is working hard"
  color="#facc15"
fi

if [ "$disk" -ge 85 ]; then
  mood="Hungry"
  msg="Disk space is almost full"
  color="#fb923c"
fi

if [ "$mem" -ge 85 ] || [ "$zombies" -gt 0 ]; then
  mood="Feverish"
  msg="High memory or zombie process"
  color="#f87171"
fi

if [ -f ~/syspet/data/prediction.txt ]; then
  if grep -qiE "warn|trouble|high|worried" ~/syspet/data/prediction.txt; then
    mood="Worried"
    msg="Brain expects high load soon"
    color="#c084fc"
  fi
fi

if [ -f ~/syspet/data/alerts.log ] && [ -s ~/syspet/data/alerts.log ]; then
  if tail -n 1 ~/syspet/data/alerts.log | grep -qiE "ALERT|WARN|SCARED|PORT|FAIL"; then
    mood="Scared"
    msg="Something suspicious happened"
    color="#ef4444"
  fi
fi

top_procs=$(ps -eo comm,%cpu --sort=-%cpu | head -n 4 | tail -n 3 | awk '{print $1 " (" $2 "%)"}' | paste -sd ", ")

cat <<JSON > ~/syspet/data/status.json
{
  "cpu": $cpu,
  "mem": $mem,
  "disk": $disk,
  "zombies": $zombies,
  "mood": "$mood",
  "msg": "$msg",
  "color": "$color",
  "top_procs": "$top_procs"
}
JSON

echo "$(date '+%Y-%m-%d %H:%M:%S'),$cpu,$mem,$disk,$mood" >> ~/syspet/data/history.csv

sleep 5
done
