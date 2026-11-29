#!/bin/bash
# 02-configure-env.sh: Setup configs, directories, and Spectrwm hotkeys

set -e

CONFIG_DIR="$HOME/.config/spectrwm"
mkdir -p "$CONFIG_DIR"

echo "Copying default spectrwm configuration..."
cp /etc/spectrwm.conf "$CONFIG_DIR/spectrwm.conf"

# Hotkey definition:
# Spectrwm uses 'modkey' (usually Mod4 / Super key).
# We bind Super+Shift+c to open/edit spectrwm.conf using Alacritty and nano.
# Let's check if the program bar/keybind exists, or append/modify it safely.

SPECTRAM_CONF="$CONFIG_DIR/spectrwm.conf"

# Add custom keybinding for editing config file if not already present
if ! grep -q "program[edit_conf]" "$SPECTRAM_CONF"; then
    echo "" >> "$SPECTRAM_CONF"
    echo "# Custom Hotkey to edit spectrwm.conf (Super + Shift + C)" >> "$SPECTRAM_CONF"
    echo "program[edit_conf] = alacritty -e nano $HOME/.config/spectrwm/spectrwm.conf" >> "$SPECTRAM_CONF"
    echo "bind[edit_conf] = MOD+Shift+c" >> "$SPECTRAM_CONF"
fi

# Configure xinitrc to launch spectrwm
echo "Creating .xinitrc..."
echo "exec spectrwm" > "$HOME/.xinitrc"

echo "Environment configuration completed!"
