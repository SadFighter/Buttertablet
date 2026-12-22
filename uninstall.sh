#!/bin/sh
[ "$(id -u)" -eq 0 ] || exec sudo "$0" "$@"
apt-get remove -y buttertablet
