#!/bin/bash
DATA_DIR="$HOME/syspet/data"
HIST="$DATA_DIR/history.csv"
ALERTS="$DATA_DIR/alerts.log"
INTERVAL=5

mkdir -p "$DATA_DIR"
[ ! -f "$HIST" ] && echo "timestamp,cpu,mem,disk,load,zombies,mood" > "$HIST"

CPU_LIMIT=70
DISK_LIMIT=85
ZOMBIE_LIMIT=5

while true; do
    ts=$(date "+%Y-%m-%d %H:%M:%S")
    cpu=$(top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8}' | cut -d. -f1)
    [ -z "$cpu" ] && cpu=0
    mem=$(free | awk '/Mem:/ {printf("%.0f", $3/$2 * 100)}')
    disk=$(df / | awk 'NR==2 {print $5}' | tr -d '%')
    load=$(awk '{print $1}' /proc/loadavg)
    zombies=$(ps aux | awk '$8 ~ /Z/ {c++} END {print c+0}')

    mood="Happy"
    if [ -f "$DATA_DIR/guard_alert.flag" ]; then
        mood="Scared"
    elif [ "$cpu" -ge "$CPU_LIMIT" ]; then
        mood="Tired"
        echo "[$ts] CPU high: ${cpu}%" >> "$ALERTS"
    elif [ "$disk" -ge "$DISK_LIMIT" ]; then
        mood="Hungry"
        echo "[$ts] Disk high: ${disk}%" >> "$ALERTS"
    elif [ "$zombies" -ge "$ZOMBIE_LIMIT" ]; then
        mood="Feverish"
        echo "[$ts] Zombies high: ${zombies}" >> "$ALERTS"
    fi

    echo "$ts,$cpu,$mem,$disk,$load,$zombies,$mood" >> "$HIST"
    echo "$ts cpu=${cpu}% mem=${mem}% disk=${disk}% z=${zombies} mood=$mood"
    sleep $INTERVAL
done
