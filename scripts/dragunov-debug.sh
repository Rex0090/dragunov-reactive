#!/bin/bash

SOUND="$HOME/dragunov-reactive/assets/Gunshot Dragunov.mp3"
LOG="$HOME/dragunov-reactive/dragunov-debug.log"
TRIGGERS="$HOME/dragunov-reactive/config/triggers.txt"

echo "$(date '+%Y-%m-%d %H:%M:%S'): 🧪 Starting Dragunov debug session" >> "$LOG"

PREV=$(mktemp)
wmctrl -l | cut -d ' ' -f 5- > "$PREV"

xprop -root -spy _NET_CLIENT_LIST | while read -r line; do
  CURRENT=$(mktemp)
  wmctrl -l | cut -d ' ' -f 5- > "$CURRENT"

  echo "$(date '+%Y-%m-%d %H:%M:%S'): 🔍 Checking window changes..." >> "$LOG"

  while read -r pattern; do
    if grep -Ei "$pattern" "$PREV"; then
      echo "$(date '+%Y-%m-%d %H:%M:%S'): 🧠 Previously matched: $pattern" >> "$LOG"
    fi
    if ! grep -Ei "$pattern" "$CURRENT"; then
      if grep -Ei "$pattern" "$PREV"; then
        echo "$(date '+%Y-%m-%d %H:%M:%S'): 🔫 Trigger fired: $pattern" >> "$LOG"
        ffplay -nodisp -autoexit "$SOUND"
        echo "$(date '+%Y-%m-%d %H:%M:%S'): $pattern closed — Dragunov fired" >> "$LOG"
      else
        echo "$(date '+%Y-%m-%d %H:%M:%S'): ❌ No match for: $pattern" >> "$LOG"
      fi
    fi
  done < "$TRIGGERS"

  mv "$CURRENT" "$PREV"
done
