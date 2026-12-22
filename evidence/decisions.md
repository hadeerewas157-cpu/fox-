# Design Decisions

## Server Choice
- Options: Python http.server, Nginx, BusyBox httpd.
- Choice: BusyBox httpd.
- Why: Lightweight, already available in Linux, and runs without installing extra tools or Docker/Python.

## Data Format
- Options: Plain text, CSV, JSON.
- Choice: CSV for history.csv and JSON for status.json.
- Why: CSV is easy to append to from bash and read with awk, while JSON is easy to fetch from JavaScript on the web page.

## Extra Metric (for VM/WSL)
- Options: Open files, logged-in users, zombie processes.
- Choice: Zombie processes.
- Why: Temperature sensors are not available inside WSL, and zombie processes are easy to check with ps aux and awk.

## Creature Choice
- Options: Cat, robot, fox.
- Choice: Fox.
- Why: Simple to build with CSS shapes and gives a clear 3D look for all 7 moods.
