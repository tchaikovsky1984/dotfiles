#!/bin/bash
# authored by: Ansul Kumar <anshulkumarg0re@gmail.com> 2026

# Configuration
BAT="BAT0"   # Double check this matches 'ls /sys/class/power_supply/'
LOW_LIMIT=20
CRITICAL_LIMIT=10
CHECK_INTERVAL=300 # Check every 5 minutes

while true; do
    # 1. Check if battery exists
    if [ -d "/sys/class/power_supply/$BAT" ]; then
        PERCENT=$(cat /sys/class/power_supply/$BAT/capacity)
        STATUS=$(cat /sys/class/power_supply/$BAT/status)

        # 2. Only run logic if we are actually draining battery
        if [ "$STATUS" == "Discharging" ]; then
            
            # Critical Alert
            if [ "$PERCENT" -le $CRITICAL_LIMIT ]; then
                dunstify -u critical -r 9991 "⚡ Battery Critical" "Only $PERCENT% left!"
            
            # Low Alert
            elif [ "$PERCENT" -le $LOW_LIMIT ]; then
                dunstify -u normal -r 9991 "🔋 Battery Low" "Battery at $PERCENT%"
            fi
        fi
    fi

    # 3. Sleep efficiently (Consumes 0 resources)
    sleep $CHECK_INTERVAL
done