#!/bin/bash
# Package the module as a .deb for Maemo 5: make -C apps/gothi-timesync deb
# Output: /project/build/deb/gothi-timesync_<VERSION>-<REV>_armel.deb
set -euo pipefail
PROJ=/project
. "$PROJ/scripts/debpack.sh"

PKG=gothi-timesync
VERSION="${VERSION:-0.1.0}"
OUT="$PROJ/build/out/gothi-timesync-$VERSION"
STAGE="$PROJ/build/deb/stage-$PKG"
HERE="$PROJ/apps/gothi-timesync"
[ -f "$OUT/module/module.json" ] || { echo "Missing build output in $OUT, run build.sh first (make build)"; exit 1; }

rm -rf "$STAGE"
mkdir -p "$STAGE/opt/gothi/modules"
cp -r "$OUT/module" "$STAGE/opt/gothi/modules/timesync"
DEBPACK_ICON="$PROJ/icons/packages/ntp-sync.png"

SECTION=user/utilities
DEPENDS="gothi (>= 0.5.0), ntp-sync"
DISPLAY_NAME="gothi: time sync"
SHORT_DESC="Module for gothi: set the clock over NTP"
LONG_DESC="Adds the entry Sync time to the menu Modules of gothi (restart gothi after the installation): the screen shows the current time, OK sets the clock and the hardware clock over NTP with the command ntp-sync and shows what it did.
The phone often has a flat clock battery and no operator time, so the clock is wrong after every restart and TLS stops working. It runs ntp-sync through sudo gainroot, the way every Maemo application gets root.
Upstream: https://github.com/n900-resurrection/nokia-n900-apps"
debpack_build
