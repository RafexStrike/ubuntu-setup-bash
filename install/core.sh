#!/bin/bash

echo "🔧 Core system setup..."

sudo apt update && sudo apt upgrade -y

echo "📦 Installing APT packages..."
xargs -a system/packages.txt sudo apt install -y

# Essential tools
sudo apt install -y git curl build-essential unzip

# Copy configs
echo "⚙️ Restoring configs..."
cp config/.bashrc ~/
cp config/.profile ~/

mkdir -p ~/.config
cp -r config/* ~/.config 2>/dev/null || true

# Git setup (customize later)
git config --global user.name "RafexStrike"
git config --global user.email "adnanrahmanrafi515@gmail.com"