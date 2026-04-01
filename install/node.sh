#!/bin/bash

echo "🟢 Installing Node via NVM..."

# Install NVM (better than system node)
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.7/install.sh | bash

export NVM_DIR="$HOME/.nvm"
source "$NVM_DIR/nvm.sh"

nvm install --lts
nvm use --lts

echo "✅ Node installed via NVM"