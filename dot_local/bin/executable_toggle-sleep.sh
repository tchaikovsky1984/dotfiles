# authored by: Ansul Kumar <anshulkumarg0re@gmail.com> 2026
if xset q | grep "DPMS is Enabled"; then
  xset s off -dpms
  dunstify -t 1000 -u critical -r 9998 "Power Saving OFF"
else
  xset s default +dpms
  dunstify -t 1000 -u normal -r 9998 "Power Saving ON"
fi