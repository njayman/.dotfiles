#!/bin/bash
# Started by i3. Inside "Xfce Session" xfce4-session already runs these, so do nothing.
pgrep -u "$USER" -x xfce4-session >/dev/null && exit 0
# Plain "i3" session: bring up the XFCE pieces we rely on.
start() { local n; n=$(basename "$1"); command -v "$1" >/dev/null || return 0; pgrep -u "$USER" -x "${n:0:15}" >/dev/null || (setsid "$@" >/dev/null 2>&1 &); }
start xfsettingsd
start xfce4-panel
start /usr/lib/x86_64-linux-gnu/xfce4/notifyd/xfce4-notifyd
start xfce4-power-manager
start /usr/libexec/polkit-mate-authentication-agent-1
start nm-applet
start blueman-applet
start pasystray
