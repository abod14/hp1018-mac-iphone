#!/bin/sh
# SPDX-License-Identifier: GPL-2.0-or-later
# Remove everything the .pkg installed:
#   sudo sh /Library/Printers/HP1020/share/uninstall.sh
[ "$(id -u)" = 0 ] || { echo "Run with: sudo sh $0" >&2; exit 1; }
cd "$(dirname "$0")" || exit 1
if [ -f /Library/LaunchDaemons/local.hp1018.airprint.plist ]; then
    sh ./phone-sharing/disable.sh
fi
sh ./driver-uninstall.sh
pkgutil --forget io.github.abod14.hp1018.driver >/dev/null 2>&1
exit 0
