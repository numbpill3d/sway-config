#!/usr/bin/env bash
# autostart — sway session init

# kill and restart notification daemon
pkill mako 2>/dev/null; sleep 0.5
mako &

# clipboard manager
pkill wl-paste 2>/dev/null
wl-paste --watch cliphist store &

# polkit auth agent
pkill -f polkit-gnome-authentication-agent-1 2>/dev/null; sleep 0.2
/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1 &

# eww stat daemons — kill any old instances first
pkill -f gh_stats.sh   2>/dev/null
pkill -f yt_stats.sh   2>/dev/null
pkill -f cc_stats.sh   2>/dev/null
pkill -f cc_tokens.py  2>/dev/null
pkill -f scan_notify.sh 2>/dev/null
pkill -f ping_daemon.sh 2>/dev/null
pkill -f chan_daemon.py 2>/dev/null
pkill -f dns_probe.sh  2>/dev/null
sleep 0.3
~/.config/eww/scripts/gh_stats.sh &
~/.config/eww/scripts/yt_stats.sh &
~/.config/eww/scripts/cc_stats.sh &
~/.config/eww/scripts/scan_notify.sh &
~/.config/eww/scripts/ping_daemon.sh &
~/.config/eww/scripts/chan_daemon.py &
~/.config/eww/scripts/dns_probe.sh --daemon &
