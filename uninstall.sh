#!/bin/sh
# SPDX-License-Identifier: GPL-2.0-or-later
# Remove phone sharing, the driver and the print queue.  Run: sudo sh ./uninstall.sh
# Note: this turns off printer sharing for the whole Mac.
set -u
cd "$(dirname "$0")" || exit 1
[ "$(id -u)" = 0 ] || { echo "Run with: sudo sh ./uninstall.sh" >&2; exit 1; }
sh ./phone-sharing/disable.sh
sh ./driver/uninstall.sh
