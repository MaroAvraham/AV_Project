#!/bin/bash

echo "Creating directories..."
mkdir -p models

echo "Downloading YOLOPv2 model weights..."
wget -O models/yolopv2.pt https://github.com/CAIC-AD/YOLOPv2/releases/download/V0.0.1/yolopv2.pt

echo "Setup complete!"
