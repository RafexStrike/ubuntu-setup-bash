#!/bin/bash

echo "📦 Installing Snap apps..."

if [ -f system/snaps.txt ]; then
    awk 'NR>1 {print $1}' system/snaps.txt | while read snap; do
        echo "Installing $snap..."
        sudo snap install "$snap" || true
    done
fi