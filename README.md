# Arch Spectrwm Out-Of-The-Box Edition

A lightweight, high-performance tiling window manager environment inspired by Manjaro Community Editions (such as i3 and Awesome), built directly on top of a clean **Arch Linux Minimal** installation.

---

## Prerequisites

This setup assumes you have already completed a minimal Arch Linux installation (either manually or using `archinstall`) with a working user account equipped with `sudo` privileges and an active internet connection. No further details on the base installation process are covered here.

---

## Setup Scripts Description

The repository provides two automated shell scripts to transition your minimal Arch system into a fully functional, sleek Spectrwm desktop environment.

### 1. `01-install-base.sh`
This script updates your system packages and installs all necessary components required for a modern tiling window manager workflow:
* **Display Server:** `xorg-server`, `xorg-xinit`, `xorg-xrandr`
* **Window Manager:** `spectrwm` (a fast, highly customizable C-based tiling manager)
* **Terminal Emulator:** `alacritty` (GPU-accelerated terminal)
* **Application Launcher & Utilities:** `dmenu`, `feh`, `picom` (compositor for transparency and animations), `nitrogen`
* **Audio & Network:** `pulseaudio`, `NetworkManager`, `pavucontrol`, `volumeicon`
* **Fonts & Icons:** `ttf-jetbrains-mono-nerd`, `otf-font-awesome` for status bars and UI elements.
* It also automatically enables and starts the `NetworkManager` background service.

### 2. `02-configure-env.sh`
This script prepares your user environment and configures keybindings:
* **Configuration Directory:** Creates `~/.config/spectrwm` and copies the system-wide template (`/etc/spectrwm.conf`) locally so you can customize it safely.
* **Hotkey Assignment:** Automatically appends a custom rule to your `spectrwm.conf` mapping **`Super + Shift + c`** (`MOD+Shift+c`) to instantly open your `spectrwm.conf` inside an Alacritty terminal using `nano`.
* **Session Initialization:** Generates a `~/.xinitrc` file configured to execute `exec spectrwm` upon running `startx`.

### 3. `03-packages.sh`
This script replicates the out-of-the-box user experience of classic Manjaro community editions (such as i3 and Awesome) by providing essential desktop utilities, application launchers, and aesthetic enhancements:
* **Application Launchers:** `rofi` (modern, highly customizable application launcher and window switcher) and `dmenu` (lightweight fallback menu).
* **Compositor:** `picom` for window transparency, fading effects, and eliminating screen tearing.
* **Wallpaper Management:** `feh` and `nitrogen` for setting and managing desktop backgrounds.
* **Display & Network Tools:** `arandr` (GUI for XRandR multi-monitor management) and `nm-connection-editor` (NetworkManager GUI applet).
* **Media & Assets:** Automatically creates a `~/Pictures/Wallpapers` directory and sets a clean default background.
  
### 4. `04-autostart-and-defaults.sh`
Connects all installed components so the environment works seamlessly out of the box upon login:
* **Primary Modifier Key:** Switches Spectrwm's default `Mod1` (`Alt`) key to `Mod4` (`Super` / Windows key).
* **Default Applications:** Overrides Spectrwm's defaults to launch **Alacritty** (`Super + Enter`), **Rofi** (`Super + d`), and **dmenu** (`Super + Shift + d`).
* **Persistent Autostart (`.xinitrc`):** Configures the keyboard layout (`de`), starts `picom` in the background, restores your desktop wallpaper via `feh` on every login, and launches `spectrwm`.

---

## Usage

1. Clone or copy the scripts to your Arch machine.
2. Make them executable:
   ```bash
   chmod +x 01-install-base.sh 02-configure-env.sh
