#!/bin/bash

set -e  # stop on error

echo "🚀 Starting FULL Ubuntu setup..."

# Give sudo upfront
sudo -v

# Run modules
bash install/core.sh
bash install/node.sh
bash install/snap.sh
bash install/ui.sh

echo "🎉 ALL DONE! Restart recommended."