#!/bin/bash

echo "Creating directories..."
mkdir -p models video

echo "Downloading YOLOPv2 model weights..."
wget -O models/yolopv2.pt https://github.com/CAIC-AD/YOLOPv2/releases/download/V0.0.1/yolopv2.pt

echo "Downloading sample dashcam video..."
wget -O video/sample.mp4 https://github.com/intel-iot-devkit/sample-videos/raw/master/car-detection.mp4

echo "Setup complete! Model and video are ready."