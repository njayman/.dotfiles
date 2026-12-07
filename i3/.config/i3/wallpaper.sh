#!/bin/bash
# Random wallpaper from ~/Pictures/Wallpapers (like the sway swaybg line).
f=$(find ~/Pictures/Wallpapers -type f 2>/dev/null | shuf -n 1)
[ -n "$f" ] && command -v feh >/dev/null && feh --no-fehbg --bg-fill "$f"
