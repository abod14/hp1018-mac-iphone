#!/bin/sh
# SPDX-License-Identifier: GPL-2.0-or-later
# Share the HP LaserJet 1018 with iPads/iPhones on the local network.
# Run:  sudo sh ./enable.sh      Undo:  sudo sh ./disable.sh
set -eu
cd "$(dirname "$0")"
QUEUE=HP_LaserJet_1020
LABEL=local.hp1018.airprint
PLIST=/Library/LaunchDaemons/$LABEL.plist
[ "$(id -u)" = 0 ] || { echo "Run with: sudo sh ./enable.sh" >&2; exit 1; }
lpstat -p "$QUEUE" >/dev/null 2>&1 || { echo "ERROR: printer queue $QUEUE not found" >&2; exit 1; }

echo "==> Turning on printer sharing (local network only)"
cupsctl --share-printers --no-remote-any
PPD=/etc/cups/ppd/$QUEUE.ppd
if ! grep -q '^\*cupsFilter: "image/urf ' "$PPD"; then
    # iPads may send Apple Raster (URF); the driver's filter reads it directly.
    TMP=$(mktemp -t hp1018ppd)
    trap 'rm -f "$TMP"' EXIT
    awk '{print} /^\*cupsFilter: "application\/vnd.cups-raster/{print "*cupsFilter: \"image/urf 0 /Library/Printers/HP1020/Filter/rastertozjs\""}' "$PPD" > "$TMP"
    grep -q '^\*cupsFilter: "image/urf ' "$TMP" || { echo "ERROR: could not prepare the printer file" >&2; exit 1; }
    lpadmin -p "$QUEUE" -P "$TMP"
fi
lpadmin -p "$QUEUE" -o printer-is-shared=true

echo "==> Announcing the printer to iPads"
launchctl bootout "system/$LABEL" >/dev/null 2>&1 || true
install -m 644 -o root -g wheel "$LABEL.plist" "$PLIST"
launchctl enable "system/$LABEL"
n=0
until launchctl bootstrap system "$PLIST" 2>/dev/null; do
    n=$((n + 1))
    [ "$n" -lt 8 ] || { echo "ERROR: the announcement service did not start" >&2; exit 1; }
    sleep 2
done
echo "==> Done"
