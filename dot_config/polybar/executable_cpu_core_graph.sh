#!/bin/bash
# authored by: Ansul Kumar <anshulkumarg0re@gmail.com> 2026

# Configuration
CORE_COUNT=4
# Note: Using the same 8-level ramp characters as before
RAMP_CHARS=(' ' '▂' '▃' '▄' '▅' '▆' '▇' '█')
RAMP_SIZE=${#RAMP_CHARS[@]}

# Get the CPU usage for all cores (0 to 3)
# 'mpstat -P ALL 1 1' runs for 1 second, printing stats for all CPUs (including 'all')
CORE_USAGES=$(mpstat -P 0-$(($CORE_COUNT - 1)) 1 1 | tail -n +4 | head -n $CORE_COUNT | awk '{printf "%d\n", 100 - $NF}')

OUTPUT=""

for USAGE in $CORE_USAGES; do
    # Calculate the ramp index (0 to 7)
    # Index = (Usage / 100) * (RAMP_SIZE - 1)
    # Use 'bc -l' for floating point division and 'int()' for conversion
    INDEX=$(echo "scale=0; ($USAGE * ($RAMP_SIZE - 1)) / 100" | bc -l | awk '{printf "%d\n", $1}')
    
    # Get the ramp character
    RAMP="${RAMP_CHARS[$INDEX]}"

    # Append the character (NO separator or colors)
    OUTPUT+="$RAMP"
done

# Print the final output
echo "$OUTPUT"