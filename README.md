# buttertablet
Screen rotation, touch/pen alignment, tablet-mode detection and on-screen keyboard for 2-in-1 laptops.

Install: `./install.sh` (from a setup script: `sh buttertablet/install.sh`), then reboot. Remove: `./uninstall.sh`.

Window managers that skip XDG autostart need one line:
- i3 / Sway: `exec buttertablet`
- dwm, bspwm, Openbox and others: `buttertablet &` in the autostart script

Commands: `buttertablet status | lock | rotate left|right|normal|inverted`
Settings: `~/.config/buttertablet.toml` (see /etc/buttertablet.toml).

Sway and X11 get touch/pen mapping. On other wlroots compositors only the screen is rotated;
map input to the built-in screen in the compositor's own config.
