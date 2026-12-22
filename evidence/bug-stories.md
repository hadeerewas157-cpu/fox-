# Bug Stories

## Bug 1: Script stopped with history path error
- What happened: collector.sh failed to write data to history.csv when run from outside the project folder.
- What we thought: We thought the script permissions were wrong.
- What it really was: We used a relative path instead of ~/syspet/data/history.csv.
- Fix: Changed all file paths in the script to full paths (~/syspet/data/...).

## Bug 2: CPU stayed stuck or showed wrong numbers
- What happened: When running yes > /dev/null &, CPU stayed high even after closing the tab.
- What we thought: We thought the web page stopped refreshing.
- What it really was: The yes command was still running in the background.
- Fix: Stopped it with killall yes and re-ran collector.sh to update status.json.

## Bug 3: Pasting long HTML code got cut off
- What happened: Pasting the full web/index.html into the terminal stopped mid-line.
- What we thought: We thought the terminal froze.
- What it really was: A very long paste broke inside the terminal buffer.
- Fix: Cancelled with Ctrl+C and pasted the file cleanly using the copy button.
