#!/bin/sh
# SPDX-License-Identifier: GPL-2.0-or-later
# Install the HP LaserJet 1018 driver on an Apple silicon Mac.
#   sudo sh ./install.sh            printing from this Mac only
#   sudo sh ./install.sh --phones   also print from iPhone/iPad on the same Wi-Fi
set -eu
cd "$(dirname "$0")"
PHONES=no
case "${1:-}" in
    "") ;;
    --phones) PHONES=yes ;;
    *) echo "Usage: sudo sh ./install.sh [--phones]" >&2; exit 1 ;;
esac
[ "$(id -u)" = 0 ] || { echo "Run with: sudo sh ./install.sh" >&2; exit 1; }
xcode-select -p >/dev/null 2>&1 || { echo "First run: xcode-select --install" >&2; exit 1; }
sh ./driver/install.sh
[ "$PHONES" = no ] || sh ./phone-sharing/enable.sh
