#!/usr/bin/env bash
set -euo pipefail

timestamp=$(date +%Y%m%d_%H%M%S)
outfile="/mnt/truenas/Brother Scans/scan_${timestamp}.pdf"
tmpfile="/tmp/scan_${timestamp}.pdf"
scanner="airscan:e1:Brother MFC-J4335DW"

notify-send "Brother Scan" "Scanning from ADF..."

if scanimage -d "$scanner" --source ADF --format=pdf > "$tmpfile" 2>/dev/null; then
    if [ -s "$tmpfile" ]; then
        mv "$tmpfile" "$outfile"
        notify-send "Brother Scan" "✓ Scan complete!
scan_${timestamp}.pdf"
        cosmic-files "/mnt/truenas/Brother Scans" &
        exit 0
    fi
fi

notify-send "Brother Scan" "ADF empty, scanning flatbed..."
scanimage -d "$scanner" --source Flatbed --format=pdf > "$outfile"
notify-send "Brother Scan" "✓ Scan complete!
scan_${timestamp}.pdf"
cosmic-files "/mnt/truenas/Brother Scans" &
