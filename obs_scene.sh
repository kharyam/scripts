#!/bin/bash

CAMERA=1
SCREEN_SHARE=2
STAND_BY=3
BACK_IN=4
WHITE_BOARD=5
NEWS=6

DISP=$(xrandr | grep -w connected | awk '{print $1}' | head -1)

if [[ $1 == $WHITE_BOARD ]]; then
  sleep 3
  xrandr --output $DISP --brightness .3
elif [[ $1 == $CAMERA ]]; then
  xrandr --output $DISP --brightness .6
else
  xrandr --output $DISP --brightness 1
fi

# Send OBS its alt+shift+N scene hotkey over obs-websocket (xdotool can't reach it on Wayland)
$HOME/bin/obs_hotkey.py $1

if [[ $1 == @($CAMERA|$SCREEN_SHARE|$NEWS) ]]; then
  lcli on
else
  lcli off
fi
