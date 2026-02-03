#!/bin/bash

# i3-resurrect-auto installer
# https://github.com/CryptLabs/i3-resurrect-auto

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="$HOME/.config/i3-resurrect-auto"
PROFILE_DIR="$HOME/.i3/i3-resurrect/profiles"

echo "Installing i3-resurrect-auto..."

# Check for i3-resurrect
if ! command -v i3-resurrect &> /dev/null; then
    echo "Warning: i3-resurrect is not installed."
    echo "Install it with: pip install i3-resurrect"
    echo "Or on Arch: yay -S i3-resurrect"
    echo ""
fi

# Check for rofi
if ! command -v rofi &> /dev/null; then
    echo "Warning: rofi is not installed."
    echo "The rofi menu scripts will not work without it."
    echo ""
fi

# Create directories
echo "Creating directories..."
mkdir -p "$CONFIG_DIR"
mkdir -p "$PROFILE_DIR"

# Copy config if it doesn't exist
if [[ ! -f "$CONFIG_DIR/config.sh" ]]; then
    echo "Creating config at $CONFIG_DIR/config.sh..."
    cp "$SCRIPT_DIR/scripts/config.sh" "$CONFIG_DIR/config.sh"
else
    echo "Config already exists at $CONFIG_DIR/config.sh (not overwriting)"
fi

# Install scripts to /usr/local/bin (requires sudo)
echo ""
read -p "Install scripts to /usr/local/bin? (requires sudo) [y/N] " -n 1 -r
echo ""

if [[ $REPLY =~ ^[Yy]$ ]]; then
    sudo install -Dm755 "$SCRIPT_DIR/scripts/save-workspaces.sh" "/usr/local/bin/i3-resurrect-save"
    sudo install -Dm755 "$SCRIPT_DIR/scripts/restore-workspaces.sh" "/usr/local/bin/i3-resurrect-restore"
    sudo install -Dm755 "$SCRIPT_DIR/scripts/i3-resurrect-rofi.sh" "/usr/local/bin/i3-resurrect-rofi"
    sudo install -Dm755 "$SCRIPT_DIR/scripts/i3-resurrect-rofi-simple.sh" "/usr/local/bin/i3-resurrect-rofi-simple"
    sudo mkdir -p "/usr/share/i3-resurrect-auto"
    sudo install -Dm644 "$SCRIPT_DIR/scripts/config.sh" "/usr/share/i3-resurrect-auto/config.sh"
    
    echo ""
    echo "Installation complete!"
    echo ""
    echo "Commands available:"
    echo "  i3-resurrect-save        - Save all workspaces"
    echo "  i3-resurrect-restore     - Restore all workspaces"
    echo "  i3-resurrect-rofi        - Rofi menu (full)"
    echo "  i3-resurrect-rofi-simple - Rofi menu (simple)"
else
    # Install to user directory instead
    USER_BIN="$HOME/.local/bin"
    mkdir -p "$USER_BIN"
    
    cp "$SCRIPT_DIR/scripts/save-workspaces.sh" "$USER_BIN/i3-resurrect-save"
    cp "$SCRIPT_DIR/scripts/restore-workspaces.sh" "$USER_BIN/i3-resurrect-restore"
    cp "$SCRIPT_DIR/scripts/i3-resurrect-rofi.sh" "$USER_BIN/i3-resurrect-rofi"
    cp "$SCRIPT_DIR/scripts/i3-resurrect-rofi-simple.sh" "$USER_BIN/i3-resurrect-rofi-simple"
    chmod +x "$USER_BIN"/i3-resurrect-*
    
    echo ""
    echo "Installation complete!"
    echo ""
    echo "Scripts installed to $USER_BIN"
    echo "Make sure $USER_BIN is in your PATH"
fi

echo ""
echo "Next steps:"
echo ""
echo "1. Edit your config:"
echo "   $CONFIG_DIR/config.sh"
echo ""
echo "2. Add to your ~/.config/i3/config:"
echo "   exec --no-startup-id i3-resurrect-restore"
echo ""
echo "3. Add to your power menu before shutdown/reboot:"
echo "   i3-resurrect-save"
echo ""
