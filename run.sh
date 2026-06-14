#!/bin/bash

# בדיקה אם המשתמש הזין נתיב לקובץ וידאו
if [ -z "$1" ]; then
  echo "Error: Please provide a video file."
  echo "Usage: ./run.sh <video_name.mp4>"
  exit 1
fi

# מתן הרשאה לתצוגת חלונות גרפיים מתוך הקונטיינר
xhost +local:docker

# הרצת הקונטיינר עם מיפוי חומרה, תצוגה ותיקיות
docker run -it --rm \
  --gpus all \
  -e DISPLAY=$DISPLAY \
  -v /tmp/.X11-unix:/tmp/.X11-unix \
  -v $(pwd):/app \
  lane-detection \
  python lane_detection.py --weights models/yolopv2.pt --source "video/$1" --nosave