#!/bin/bash
# 01-install-base.sh: Install essential packages for Arch Spectrwm setup

set -e

echo "Updating system and installing base packages..."
sudo pacman -Syu --noconfirm

# Xorg & Spectrwm & Terminal & Status Bar
sudo pacman -S --noconfirm \
    xorg-server xorg-xinit xorg-xrandr \
    spectrwm \
    alacritty \
    dmenu \
    feh \
    picom \
    polybar \
    nitrogen \
    git \
    base-devel \
    networkmanager \
    pulseaudio \
    pulseaudio-alsa \
    pavucontrol \
    volumeicon \
    otf-font-awesome \
    ttf-dejavu \
    ttf-jetbrains-mono-nerd

echo "Enabling NetworkManager..."
sudo systemctl enable NetworkManager

echo "Base installation completed successfully!"
