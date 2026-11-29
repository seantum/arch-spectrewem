#!/bin/bash
# 04-autostart-and-defaults.sh: Wire up autostart, Super-key, Alacritty & Rofi defaults

set -e

SPECTRAM_CONF="$HOME/.config/spectrwm/spectrwm.conf"

echo "1. Setting Super (Mod4) as primary modkey..."
# Ersetzt Standard Mod1 (Alt) durch Mod4 (Windows/Super-Taste)
if grep -q "^# modkey" "$SPECTRAM_CONF"; then
    sed -i 's/^# modkey.*/modkey = Mod4/' "$SPECTRAM_CONF"
elif grep -q "^modkey" "$SPECTRAM_CONF"; then
    sed -i 's/^modkey.*/modkey = Mod4/' "$SPECTRAM_CONF"
else
    echo "modkey = Mod4" >> "$SPECTRAM_CONF"
fi

echo "2. Binding Alacritty as default terminal & Rofi as launcher..."
cat << 'EOF' >> "$SPECTRAM_CONF"

# --- Out-of-the-Box Manjaro-Style Overrides ---
program[term] = alacritty
bind[term] = MOD+Return

program[menu] = rofi -show drun
bind[menu] = MOD+d

# Optional: dmenu fallback on Super+Shift+d
program[dmenu_run] = dmenu_run
bind[dmenu_run] = MOD+Shift+d
EOF

echo "3. Configuring .xinitrc for persistent wallpaper, compositor & tray..."
cat << 'EOF' > "$HOME/.xinitrc"
#!/bin/sh

# Keyboard layout (German / Austrian)
setxkbmap de &

# Compositor for transparency & tear-free rendering
picom -b &

# Restore wallpaper on every login
if [ -f "$HOME/Pictures/Wallpapers/default.jpg" ]; then
    feh --bg-scale "$HOME/Pictures/Wallpapers/default.jpg" &
fi

# Start Spectrwm
exec spectrwm
EOF

chmod +x "$HOME/.xinitrc"

echo "Out-of-the-box integration complete! Run 'startx' or restart Spectrwm (Super+q)."
