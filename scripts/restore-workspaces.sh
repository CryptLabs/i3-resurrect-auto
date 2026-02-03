#!/bin/bash

# Restore all i3 workspaces from profiles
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
    echo "Error: No config file found"
    exit 1
fi

# Wait for i3 to fully initialise
sleep "$RESTORE_DELAY"

# Check if profile directory exists
if [[ ! -d "$PROFILE_DIR" ]]; then
    echo "Profile directory not found: $PROFILE_DIR"
    echo "Run save-workspaces.sh first to create profiles"
    exit 1
fi

# Restore each workspace from its corresponding profile
for num in "${!workspace_map[@]}"; do
    profile="${workspace_map[$num]}"
    
    # Check if profile exists before restoring
    if [[ -f "$PROFILE_DIR/${profile}_layout.json" ]]; then
        i3-resurrect restore -w "$num" -p "$profile" -d "$PROFILE_DIR"
    fi
done
