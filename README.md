
### Before getting started, ensure the following
* **Docker** - Installed and running in the background.
* **NVIDIA GPU** - A supported graphics card
* **NVIDIA Container Toolkit** - access the GPU and accelerate the model.
* **X11 Server** - (built into Ubuntu/WSL2).

---

## ----Installation and Usage----

### 1. Execution Permissions
chmod +x setup.sh run.sh

### 2. Download Resources (Setup)
./setup.sh

### 3. Build the Docker Image
docker build -t lane-detection .

### 4. Run the Project
./run.sh <video_name.mp4>