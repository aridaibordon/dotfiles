#!/usr/bin/env bash

# Terminate already running bar instances
killall -q polybar
# If all your bars have ipc enabled, you can use 
# polybar-msg cmd quit

# Open default polybar config
polybar
