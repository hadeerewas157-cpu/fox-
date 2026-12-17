# SysPet - Foxy

monitoring project that shows system health as a fox on a web page.

files:
- collector/collector.sh (reads cpu, mem, disk, load, zombies)
- brain/brain.sh (average of last 10 cpu values)
- guard/guard.sh (checks new ports)
- web/index.html (fox page + alerts)

run:
./start.sh
open http://localhost:8088
