#!/bin/sh
# Build an OpenWrt image from one of the profiles in this directory.
#
#   ./profiles/build.sh wg3526-unifi
#   ./profiles/build.sh unifiac-iw
#
set -e

TOPDIR="$(cd "$(dirname "$0")/.." && pwd)"
profile="${1:-wg3526-unifi}"
jobs="${JOBS:-$(nproc)}"

cd "$TOPDIR"

if [ ! -f "profiles/$profile.config" ]; then
    echo "unknown profile: $profile" >&2
    ls profiles/*.config
    exit 1
fi

cp "profiles/$profile.config" .config
yes '' | make oldconfig
make -j"$jobs"

echo
echo "images in bin/targets/:"
find bin/targets -name '*sysupgrade.bin' -newer profiles/"$profile".config
