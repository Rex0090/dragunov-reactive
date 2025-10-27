#!/bin/bash

SOUND="$HOME/dragunov-reactive/assets/Gunshot Dragunov.mp3"
LOG="$HOME/dragunov-reactive/test-trigger.log"
TRIGGERS="$HOME/dragunov-reactive/config/triggers.txt"

echo "$(date): 🔍 Starting test" >> "$LOG"

# List current windows
wmctrl -l | cut -d ' ' -f 5- > /tmp/current-windows.txt
echo "$(date): 🧠 Current windows:" >> "$LOG"
cat /tmp/current-windows.txt >> "$LOG"

# Check for trigger match
while read -r keyword; do
  if grep -i "$keyword" /tmp/current-windows.txt; then
    echo "$(date): ✅ Match found: $keyword" >> "$LOG"
    ffplay -nodisp -autoexit "$SOUND"
  else
    echo "$(date): ❌ No match for: $keyword" >> "$LOG"
  fi
done < "$TRIGGERS"

echo "$(date): ✅ Test complete" >> "$LOG"
