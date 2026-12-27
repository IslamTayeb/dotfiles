#!/bin/zsh
# Boot health check. Run about 10 minutes after logging in, then compare with the baseline.
#
# BASELINE (boot of 2026-11-14 21:42, before any fixes, measured at 9-11 min uptime):
#   5-min load average ........ 51     (8 cores; under 8 is healthy)
#   Spotlight CPU seconds ..... ~600   (mds_stores 372s + mds 164s + corespotlightd 58s)
#   Adobe CPU seconds ......... ~140
#   yabai start after boot .... 72s    (apps had opened 46s before it)
#   New mds_stores report ..... yes    (also after the Nov 7 and Nov 12 boots)

secs() { ps -Ao time,comm | grep -E "$1" | awk '{split($1,a,":"); s+=a[1]*60+a[2]} END{print s+0}'; }
boot=$(sysctl -n kern.boottime | sed -E 's/^\{ sec = ([0-9]+),.*/\1/')
ref=$(mktemp); touch -t "$(date -r $boot +%Y%m%d%H%M.%S)" "$ref"
now=$(date +%s)

echo "Uptime ..................... $(( (now-boot)/60 )) min"
echo "Load (1m 5m 15m) ........... $(sysctl -n vm.loadavg | tr -d '{}')"
echo "Spotlight CPU seconds ...... $(secs 'mds|mdworker|corespotlightd|CGPDFService')"
echo "Adobe CPU seconds .......... $(secs 'Adobe|Creative Cloud|Core Sync')"
ypid=$(pgrep -x yabai | head -1)
if [ -n "$ypid" ]; then
  ystart=$(date -j -f "%a %b %d %T %Y" "$(ps -o lstart= -p $ypid | xargs)" +%s 2>/dev/null)
  echo "yabai start after boot ..... $(( ystart-boot ))s"
fi
echo "Spotlight reports since boot:"
find /Library/Logs/DiagnosticReports ~/Library/Logs/DiagnosticReports -type f \
  \( -name 'mds_stores*' -o -name 'corespotlightd*' \) -newer "$ref" 2>/dev/null | sed 's|.*/|   |'
echo "Top 5 by CPU time since boot:"
ps -Ao time,comm | sort -rn | head -5 | sed -E 's|/.*/||; s/^/   /'
