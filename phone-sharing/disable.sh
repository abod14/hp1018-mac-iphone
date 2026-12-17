#!/bin/sh
# SPDX-License-Identifier: GPL-2.0-or-later
# Stop sharing the HP LaserJet 1018 with the local network.
set -u
LABEL=local.hp1018.airprint
[ "$(id -u)" = 0 ] || { echo "Run with: sudo sh ./disable.sh" >&2; exit 1; }
launchctl bootout "system/$LABEL" >/dev/null 2>&1
rm -f "/Library/LaunchDaemons/$LABEL.plist"
lpadmin -p HP_LaserJet_1020 -o printer-is-shared=false
cupsctl --no-share-printers
echo "==> Done"
