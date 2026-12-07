#!/bin/bash
# X11 version of the sway nightlight.sh (wl-gammactl -> xrandr --gamma).
CACHE="${XDG_CACHE_HOME:-$HOME/.cache}/x11-gamma"
DEFAULT_GAMMA=1.0; STEP=0.05; MIN_GAMMA=0.5; MAX_GAMMA=1.5
outputs() { xrandr --query | awk '/ connected/{print $1}'; }
apply() { for o in $(outputs); do xrandr --output "$o" --gamma "$1:$1:$1"; done; }
get_gamma() { [ -f "$CACHE" ] && cat "$CACHE" || echo "$DEFAULT_GAMMA"; }
set_gamma() { printf '%s' "$1" > "$CACHE"; }
case "$1" in
  toggle) if [ -f "$CACHE" ]; then rm "$CACHE"; apply 1; else apply "$(get_gamma)"; fi ;;
  warmer) g=$(echo "$(get_gamma) - $STEP" | bc); [ "$(echo "$g < $MIN_GAMMA" | bc -l)" = 1 ] && g=$MIN_GAMMA; set_gamma "$g"; apply "$g" ;;
  cooler) g=$(echo "$(get_gamma) + $STEP" | bc); [ "$(echo "$g > $MAX_GAMMA" | bc -l)" = 1 ] && g=$MAX_GAMMA; set_gamma "$g"; apply "$g" ;;
  gamma)  get_gamma ;;
esac
