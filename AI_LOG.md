# AI Log
- used AI to figure out how to run without docker/python on ubuntu wsl
- used busybox httpd instead of python server
- changed port from 8080 to 8088 because 8080 was busy
- used AI to find why the page data never changed: collector.sh ran only once, so we put it in a while loop (every 5s)
- used AI to make start.sh link web/data to ~/syspet/data for any user (it pointed to /home/hadeer)
