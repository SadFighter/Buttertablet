#!/bin/sh
set -e
cd "$(dirname "$0")"
out=${OUT:-.}
d=$(mktemp -d); chmod 755 "$d"
install -Dm755 buttertablet "$d/usr/bin/buttertablet"
install -Dm644 buttertablet.desktop "$d/etc/xdg/autostart/buttertablet.desktop"
install -Dm644 70-buttertablet.rules "$d/usr/lib/udev/rules.d/70-buttertablet.rules"
install -Dm644 buttertablet.toml "$d/etc/buttertablet.toml"
mkdir "$d/DEBIAN"
printf '/etc/buttertablet.toml\n/etc/xdg/autostart/buttertablet.desktop\n' > "$d/DEBIAN/conffiles"
cat > "$d/DEBIAN/control" <<C
Package: buttertablet
Version: 0.1.0
Architecture: all
Maintainer: buttertablet contributors <noreply@example.org>
Depends: python3 (>= 3.11), python3-evdev, iio-sensor-proxy, udev, coreutils
Recommends: x11-xserver-utils, xinput, onboard, wlr-randr, wvkbd
Description: 2-in-1 laptop support: rotation, touch and pen, tablet mode
C
printf '#!/bin/sh\nudevadm control --reload || true\nudevadm trigger --subsystem-match=input || true\n' > "$d/DEBIAN/postinst"
chmod 755 "$d/DEBIAN/postinst"
dpkg-deb --root-owner-group --build "$d" "$out/buttertablet_0.1.0_all.deb"
rm -rf "$d"
