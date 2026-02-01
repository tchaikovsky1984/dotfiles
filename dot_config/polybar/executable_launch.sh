#!/usr/bin/env bash
# authored by: Ansul Kumar <anshulkumarg0re@gmail.com> 2026

# Terminate existing bar instances
polybar-msg cmd quit

# Launch bar
echo "---" | tee -a /tmp/polybar1.log 
polybar TokyoNight 2>&1 | tee -a /tmp/polybar1.log & disown

echo "Bars launched..."