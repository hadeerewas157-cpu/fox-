# DESIGN

log format: csv
timestamp,cpu,mem,disk,load,zombies,mood

thresholds:
cpu >= 70 -> Tired
disk >= 85 -> Hungry
zombies >= 5 -> Feverish

pet: Foxy (red fox)
extra metric: zombie processes (since i am on wsl)
report: simple html table with min/max/avg
