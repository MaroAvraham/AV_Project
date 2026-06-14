#!/bin/bash

# Check if the user provided a video file path
if [ -z "$1" ]; then
  echo "Error: Please provide a video file."
  echo "Usage: ./run.sh <video_name.mp4>"
  exit 1
fi

# Grant permissions for graphical interface (GUI) display from the container
xhost +local:docker

# Run the container with hardware, display, and volume mappings
docker run -it --rm \
  --gpus all \
  -e DISPLAY=$DISPLAY \
  -v /tmp/.X11-unix:/tmp/.X11-unix \
  -v $(pwd):/app \
  lane-detection \
  python lane_detection.py --weights models/yolopv2.pt --source "video/$1" --nosave
