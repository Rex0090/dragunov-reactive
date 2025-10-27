#!/bin/bash

TRIGGERS="$HOME/dragunov-reactive/config/triggers.txt"
TEMP=$(mktemp)

# Load current triggers into editable Zenity text box
zenity --text-info \
  --editable \
  --title="Edit Dragunov Triggers" \
  --filename="$TRIGGERS" \
  --width=500 \
  --height=400 > "$TEMP"

# If user saved changes, overwrite the original file
if [ $? -eq 0 ]; then
  cp "$TEMP" "$TRIGGERS"
  notify-send "✅ Trigger list updated"
else
  notify-send "⚠️ Trigger edit cancelled"
fi

rm "$TEMP"
