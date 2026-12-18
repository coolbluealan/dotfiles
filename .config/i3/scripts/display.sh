#!/bin/bash

if xrandr | grep -q '^HDMI-1 connected'; then
  xrandr \
    --output eDP-1 --auto --pos 0x0 \
    --output HDMI-1 --auto --scale 1.5x1.5 --pos 2560x0 --primary
else
  xrandr \
    --output eDP-1 --auto --primary \
    --output HDMI-1 --off
fi
