#!/bin/bash
DATA_DIR="$HOME/syspet/data"
HIST="$DATA_DIR/history.csv"
PRED="$DATA_DIR/prediction.txt"

while true; do
    if [ -f "$HIST" ] && [ "$(wc -l < "$HIST")" -gt 3 ]; then
        avg=$(tail -n 10 "$HIST" | awk -F, '{s+=$2; n++} END {if(n>0) printf("%.1f", s/n); else print 0}')
        high=$(awk -v a="$avg" 'BEGIN {print (a >= 50) ? 1 : 0}')
        if [ "$high" -eq 1 ]; then
            echo "Worried|Last 10 CPU avg is ${avg}%, going up" > "$PRED"
        else
            echo "Happy|Last 10 CPU avg is ${avg}%, looks fine" > "$PRED"
        fi
    else
        echo "Happy|Waiting for more readings" > "$PRED"
    fi
    sleep 10
done
