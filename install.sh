#!/bin/sh
# Install buttertablet. Safe to run again; works from an installer or by hand.
set -e
[ "$(id -u)" -eq 0 ] || exec sudo "$0" "$@"
here=$(cd "$(dirname "$0")" && pwd)
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
chmod 755 "$tmp"
OUT="$tmp" sh "$here/build-deb.sh"
apt-get update
apt-get install -y "$tmp"/buttertablet_*_all.deb
