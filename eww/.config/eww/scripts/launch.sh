#!/usr/bin/env bash
pkill -x eww 2>/dev/null
sleep 0.3
# one bar per monitor; ponytail: assumes monitors are indexed 0..N-1
n=$(swaymsg -t get_outputs | grep -c '"active": true')
for ((i = 0; i < n; i++)); do
  eww open bar --id "bar-$i" --screen "$i"
done
