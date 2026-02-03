#!/bin/bash

# Save all i3 workspaces to profiles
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
    # Copy system config to user dir on first run
    mkdir -p "$(dirname "$CONFIG_USER")"
    cp "$CONFIG_SYSTEM" "$CONFIG_USER"
    echo "Created config at $CONFIG_USER - please edit it for your setup"
    source "$CONFIG_USER"
else
    echo "Error: No config file found"
    echo "Create one at: $CONFIG_USER"
    exit 1
fi

# Ensure profile directory exists
mkdir -p "$PROFILE_DIR"

# Save each workspace to its corresponding profile
for num in "${!workspace_map[@]}"; do
    profile="${workspace_map[$num]}"
    i3-resurrect save --swallow="$SWALLOW_CRITERIA" -w "$num" -p "$profile" -d "$PROFILE_DIR"
done

# Optional: send notification
if command -v notify-send &> /dev/null; then
    notify-send "i3-resurrect" "Workspaces saved successfully"
fi
