#!/bin/bash

while true; do
    # Check port 81 with a 2-second timeout (since it's localhost)
    if ! curl -s --connect-timeout 2 http://127.0.0.1:81 > /dev/null; then
        echo "$(date): NPM port 81 dropped! Triggering systemctl restart npm..." >> /var/log/npm-watchdog.log
        systemctl restart npm
        
        # Give NPM 15 seconds to fully boot up before checking again
        sleep 15
    fi
    
    # Wait 5 seconds before the next check
    sleep 5
done

