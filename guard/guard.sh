#!/bin/bash
DATA="$HOME/syspet/data"
ALERTS="$DATA/alerts.log"
FLAG="$DATA/guard_alert.flag"
BASE="$DATA/baseline_ports.txt"

ss -tuln | awk 'NR>1 {print $5}' | sort -u > "$BASE"

while true; do
    t=$(date "+%Y-%m-%d %H:%M:%S")
    ss -tuln | awk 'NR>1 {print $5}' | sort -u > "$DATA/now_ports.txt"

    # check 1: new port
    p=$(comm -13 "$BASE" "$DATA/now_ports.txt")

    # check 2: high cpu process
    h=$(ps -eo comm,%cpu --no-headers | awk '$2+0 > 80 {print $1}' | head -n 1)

    if [ -n "$p" ]; then
        echo "new port: $p" > "$FLAG"
        echo "[$t] new port: $p" >> "$ALERTS"
    elif [ -n "$h" ]; then
        echo "high cpu: $h" > "$FLAG"
        echo "[$t] high cpu process: $h" >> "$ALERTS"
    else
        rm -f "$FLAG"
    fi

    sleep 10
done
