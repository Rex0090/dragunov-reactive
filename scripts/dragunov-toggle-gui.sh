#!/bin/bash

AUTOSTART="$HOME/.config/autostart/dragunov-selective.desktop"
DISABLED="$HOME/.config/autostart/dragunov-selective.desktop.disabled"

if [ -f "$AUTOSTART" ]; then
  mv "$AUTOSTART" "$DISABLED"
  zenity --info --text="🔕 Dragunov trigger disabled at startup"
elif [ -f "$DISABLED" ]; then
  mv "$DISABLED" "$AUTOSTART"
  zenity --info --text="🔔 Dragunov trigger enabled at startup"
else
  zenity --error --text="⚠️ No Dragunov autostart entry found"
fi
