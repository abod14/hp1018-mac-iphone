#!/bin/sh
# SPDX-License-Identifier: GPL-2.0-or-later
# Build the double-click installer. Needs the Command Line Tools.
#   sh ./installer/build-pkg.sh OUT.pkg
# To sign, set APP_ID and INSTALLER_ID to the names of your "Developer ID
# Application" and "Developer ID Installer" certificates.
set -eu
VERSION=1.1
MIN=13.0
[ $# = 1 ] || { echo "Usage: sh ./installer/build-pkg.sh OUT.pkg" >&2; exit 1; }
case "$1" in /*) OUT="$1" ;; *) OUT="$(pwd)/$1" ;; esac
cd "$(dirname "$0")/.."
W=$(mktemp -d -t hp1018pkg); trap 'rm -rf "$W"' EXIT
R="$W/root"
mkdir -p "$R/Filter" "$R/bin" "$R/Firmware" "$R/share/phone-sharing" "$W/sd" "$W/res" "$W/pk"

F=driver/src/foo2zjs
build() { o="$1"; shift; cc -O2 -arch arm64 -mmacosx-version-min=$MIN -Wno-deprecated-declarations -o "$o" "$@"; }
build "$R/Filter/foo2zjs" $F/foo2zjs.c $F/jbig.c $F/jbig_ar.c
build "$R/bin/zjsdecode" $F/zjsdecode.c $F/jbig.c $F/jbig_ar.c
build "$R/bin/arm2hpdl" $F/arm2hpdl.c
build "$R/Filter/rastertozjs" -DFOO2ZJS_PATH='"/Library/Printers/HP1020/Filter/foo2zjs"' driver/src/rastertozjs.c -lcups
for b in Filter/foo2zjs Filter/rastertozjs bin/zjsdecode bin/arm2hpdl; do
    if [ -n "${APP_ID:-}" ]; then
        codesign --force --options runtime --timestamp --sign "$APP_ID" "$R/$b"
    else
        codesign --force --sign - "$R/$b"
    fi
done

cp driver/scripts/hp1020-fwd driver/scripts/hp1020-tool driver/scripts/hp1020-common.sh "$R/bin/"
cp driver/scripts/hp1020.conf driver/test/testpage.pdf LICENSE driver/launchd/local.hp1020.fwloader.plist "$R/share/"
cp $F/COPYING "$R/share/COPYING.foo2zjs"
cp driver/uninstall.sh "$R/share/driver-uninstall.sh"
cp installer/uninstall.sh "$R/share/"
cp phone-sharing/enable.sh phone-sharing/disable.sh phone-sharing/local.hp1018.airprint.plist "$R/share/phone-sharing/"
# iPads may send Apple Raster (URF); the filter reads it directly.
awk '{print} /^\*cupsFilter: "application\/vnd.cups-raster/{print "*cupsFilter: \"image/urf 0 /Library/Printers/HP1020/Filter/rastertozjs\""}' \
    driver/ppd/HP-LaserJet-1020-arm64.ppd > "$W/p.ppd"
grep -q '^\*cupsFilter: "image/urf ' "$W/p.ppd"
gzip -9n < "$W/p.ppd" > "$R/share/HP-LaserJet-1020-arm64.ppd.gz"
find "$R" -type d -exec chmod 755 {} +
find "$R" -type f -exec chmod 644 {} +
chmod 755 "$R"/Filter/* "$R/bin/hp1020-fwd" "$R/bin/hp1020-tool" "$R/bin/zjsdecode" "$R/bin/arm2hpdl"
xattr -cr "$R"

# The firmware list lives in driver/build.sh; take it from there.
sed -n -e '/^FW_COMMIT=/p' -e '/^FW_BASE=/p' -e '/^FW_LIST=/,/"$/p' driver/build.sh > "$W/sd/firmware.list"
grep -q '^1018 ' "$W/sd/firmware.list"
cp installer/scripts-driver/* "$W/sd/"
cp -R installer/scripts-phones "$W/sp"
chmod 755 "$W"/sd/*install "$W"/sp/*install
pkgbuild --quiet --root "$R" --scripts "$W/sd" --identifier io.github.abod14.hp1018.driver --version $VERSION \
    --install-location /Library/Printers/HP1020 --ownership recommended "$W/pk/driver.pkg"
pkgbuild --quiet --nopayload --scripts "$W/sp" --identifier io.github.abod14.hp1018.phones --version $VERSION "$W/pk/phones.pkg"
cp installer/resources/* "$W/res/"; cp LICENSE "$W/res/LICENSE.txt"
sed "s/@VERSION@/$VERSION/" installer/distribution.xml > "$W/d.xml"
set -- --distribution "$W/d.xml" --resources "$W/res" --package-path "$W/pk"
[ -z "${INSTALLER_ID:-}" ] || set -- "$@" --sign "$INSTALLER_ID" --timestamp
productbuild --quiet "$@" "$OUT"
echo "built $OUT"
