#!/bin/bash

echo "🚀 Starting Ubuntu setup..."

# 1. Update system
sudo apt update && sudo apt upgrade -y

# 2. Install essential packages
echo "📦 Installing packages..."
xargs -a packages.txt sudo apt install -y

# 3. Install dev tools (add your stack)
sudo apt install -y git curl build-essential

# Node (LTS)
curl -fsSL https://deb.nodesource.com/setup_lts.x | sudo -E bash -
sudo apt install -y nodejs

# 4. Restore configs
echo "⚙️ Restoring configs..."
cp .bashrc ~/
cp .profile ~/

# Optional: config folder
cp -r config ~/.config

# 5. Git setup (you can customize)
#git config --global user.name "Your Name"
#git config --global user.email "your@email.com"

echo "✅ Setup complete!"
