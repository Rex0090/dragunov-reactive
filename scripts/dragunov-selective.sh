#!/bin/bash

SOUND="$HOME/dragunov-reactive/assets/Gunshot Dragunov.mp3"
LOG="$HOME/dragunov-reactive/dragunov-events.log"

PREV=$(mktemp)
wmctrl -l | cut -d ' ' -f 5- > "$PREV"

xprop -root -spy _NET_CLIENT_LIST | while read -r line; do
  CURRENT=$(mktemp)
  wmctrl -l | cut -d ' ' -f 5- > "$CURRENT"

  for keyword in "Firefox" "Konsole" "Copilot"; do
    if grep -i "$keyword" "$PREV" && ! grep -i "$keyword" "$CURRENT"; then
      ffplay -nodisp -autoexit "$SOUND"
      echo "$(date): $keyword closed — Dragunov fired" >> "$LOG"
    fi
  done

  mv "$CURRENT" "$PREV"
done

TRIGGERS="$HOME/dragunov-reactive/config/triggers.txt"

while read -r pattern; do
  if grep -Ei "$pattern" "$PREV" && ! grep -Ei "$pattern" "$CURRENT"; then
    ffplay -nodisp -autoexit "$SOUND"
    echo "$(date): $pattern closed — Dragunov fired" >> "$LOG"
  fi
done < "$TRIGGERS"

