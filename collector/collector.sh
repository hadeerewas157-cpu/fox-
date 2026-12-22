
#!/bin/bash

cpu=$(top -bn1 | grep "Cpu(s)" | awk '{print int($2 + $4)}')
mem=$(free | awk '/Mem:/ {printf("%.0f", $3/$2 * 100)}')
disk=$(df / | awk 'NR==2 {print $5}' | tr -d '%')

if [ "$cpu" -lt 10 ]; then
    mood="Sleeping"
    msg="Zzz... system is quiet"
    color="#7c98b3"
elif [ "$cpu" -lt 45 ]; then
    mood="Happy"
    msg="All good!"
    color="#4ade80"
elif [ "$cpu" -lt 80 ]; then
    mood="Focused"
    msg="Working hard..."
    color="#facc15"
else
    mood="Panicking"
    msg="CPU is too high!"
    color="#f87171"
fi

if [ "$mem" -ge 85 ] || [ "$disk" -ge 90 ]; then
    mood="Stressed"
    msg="Low memory or disk space"
    color="#fb923c"
fi

top_procs=$(ps -eo comm,%cpu --sort=-%cpu | head -n 4 | tail -n 3 | awk '{print $1 " (" $2 "%)"}' | paste -sd ", ")

cat <<EOF > ~/syspet/data/status.json
{
  "cpu": $cpu,
  "mem": $mem,
  "disk": $disk,
  "mood": "$mood",
  "msg": "$msg",
  "color": "$color",
  "top_procs": "$top_procs"
}
EOF

echo "$(date '+%Y-%m-%d %H:%M:%S'),$cpu,$mem,$disk,$mood" >> ~/syspet/data/history.csv
