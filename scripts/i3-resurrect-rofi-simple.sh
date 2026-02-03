#!/bin/bash

# Simple rofi menu for i3-resurrect operations
# https://github.com/CryptLabs/i3-resurrect-auto

# Config locations (in order of priority)
CONFIG_USER="$HOME/.config/i3-resurrect-auto/config.sh"
CONFIG_SYSTEM="/usr/share/i3-resurrect-auto/config.sh"
CONFIG_LOCAL="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/config.sh"

# Find and source config
if [[ -f "$CONFIG_USER" ]]; then
    source "$CONFIG_USER"
elif [[ -f "$CONFIG_LOCAL" ]]; then
    source "$CONFIG_LOCAL"
elif [[ -f "$CONFIG_SYSTEM" ]]; then
    mkdir -p "$(dirname "$CONFIG_USER")"
    cp "$CONFIG_SYSTEM" "$CONFIG_USER"
    source "$CONFIG_USER"
else
    notify-send "i3-resurrect-auto" "Error: No config file found"
    exit 1
fi

ACTIONS=("Restore" "Save" "Delete")
TARGETS=("Both" "Programs" "Layout")

# Use rofi in dmenu mode
DMENU="rofi -dmenu -i"

prompt="i3-resurrect"
action=$(printf "%s\n" "${ACTIONS[@]}" | $DMENU -p "$prompt")

case $action in
    Save)
        command="i3-resurrect save --swallow=$SWALLOW_CRITERIA -p"
        ;;
    Restore)
        command="i3-resurrect restore -p"
        ;;
    Delete)
        command="i3-resurrect rm -p"
        ;;
    *)
        exit 1
        ;;
esac

prompt="Profile"
profile=$(i3-resurrect ls profiles -d "$PROFILE_DIR" 2>/dev/null | awk '{$NF=""; $1=""; print $0}' | uniq | $DMENU -p "$prompt" | xargs)

if [[ -z "$profile" ]]; then
    exit 1
fi

prompt="Target"
target=$(printf "%s\n" "${TARGETS[@]}" | $DMENU -p "$prompt")

case $target in
    Programs)
        target_option="--programs-only"
        ;;
    Layout)
        target_option="--layout-only"
        ;;
    Both)
        target_option=""
        ;;
    *)
        exit 1
        ;;
esac

$command "$profile" $target_option -d "$PROFILE_DIR"
