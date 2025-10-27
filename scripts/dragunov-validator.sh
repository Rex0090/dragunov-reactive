#!/bin/bash

LOG="$HOME/dragunov-reactive/dragunov-validator.log"
SOUND="$HOME/dragunov-reactive/assets/Gunshot Dragunov.mp3"
AUTOSTART="$HOME/.config/autostart/dragunov-selective.desktop"
FIX_MODE=false

if [[ "$1" == "--fix" ]]; then
  FIX_MODE=true
  echo "$(date '+%Y-%m-%d %H:%M:%S'): 🛠️ Running in FIX mode" >> "$LOG"
fi

timestamp() {
  echo "$(date '+%Y-%m-%d %H:%M:%S')"
}

check_tool() {
  if command -v "$1" >/dev/null 2>&1; then
    echo "$(timestamp): ✅ $1 found" >> "$LOG"
  else
    echo "$(timestamp): ❌ $1 missing" >> "$LOG"
    notify-send "❌ Missing tool: $1"
    if $FIX_MODE; then
      echo "$(timestamp): 🛠️ Attempting to install $1..." >> "$LOG"
      sudo apt install -y "$1" >> "$LOG" 2>&1
      if command -v "$1" >/dev/null 2>&1; then
        echo "$(timestamp): ✅ $1 installed successfully" >> "$LOG"
        notify-send "✅ Installed: $1"
      else
        echo "$(timestamp): ❌ Failed to install $1" >> "$LOG"
        notify-send "❌ Failed to install: $1"
      fi
    fi
  fi
}

echo "$(timestamp): 🔍 Starting Dragunov system validation" >> "$LOG"

# Check tools
for tool in wmctrl ffplay xprop zenity; do
  check_tool "$tool"
done

# Check sound file
if [ -f "$SOUND" ]; then
  echo "$(timestamp): ✅ Sound file found" >> "$LOG"
  ffplay -nodisp -autoexit "$SOUND" >/dev/null 2>&1
else
  echo "$(timestamp): ❌ Sound file missing" >> "$LOG"
  notify-send "❌ Dragunov sound file missing"
fi

# Check autostart
if [ -f "$AUTOSTART" ]; then
  echo "$(timestamp): ✅ Autostart entry found" >> "$LOG"
else
  echo "$(timestamp): ❌ Autostart entry missing" >> "$LOG"
  notify-send "❌ Dragunov autostart entry missing"
fi

echo "$(timestamp): ✅ Validation complete" >> "$LOG"
notify-send "✅ Dragunov system validation complete"
