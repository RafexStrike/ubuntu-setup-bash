#!/bin/bash

echo "🎨 Setting up UI..."

# Install GNOME tools
sudo apt install -y gnome-tweaks gnome-shell-extensions dconf-cli

# Restore GNOME settings
if [ -f system/gnome-settings.conf ]; then
    echo "Restoring GNOME settings..."
    dconf load / < system/gnome-settings.conf
fi

# Restore extensions
if [ -f system/extensions.txt ]; then
    echo "Enabling extensions..."
    while read ext; do
        gnome-extensions enable "$ext" || true
    done < system/extensions.txt
fi