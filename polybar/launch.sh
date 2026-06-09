#!/bin/bash

# Kill existing polybar instances
killall -q polybar

# Wait until processes are killed
while pgrep -u $UID -x polybar >/dev/null; do sleep 0.1; done

# Launch polybar
polybar main --config="$HOME/.config/polybar/config.ini" 2>&1 | tee -a /tmp/polybar.log &

echo "Polybar launched"
