# Real-Time Autonomous Driving Perception (YOLOPv2 + Docker GPU) 🚗👁️

A multi-task panoptic perception pipeline for autonomous driving based on **YOLOPv2** (PyTorch/TorchScript). The system performs simultaneous **traffic object detection**, **drivable area segmentation**, and **lane line detection** in real time.

Fully containerized with **Docker**, leveraging **NVIDIA GPU hardware acceleration (CUDA/FP16)** and **X11 Display forwarding** for embedded / edge Linux deployments.

---

## 📸 Demo & Visualization
![Panoptic Perception Output](./docs/demo.gif) <!-- Place a GIF or screenshot of your output here -->

The model processes video/camera input and simultaneously outputs:
- 🟥 **Bounding Boxes:** Vehicle detection with confidence scores.
- 🟢 **Drivable Area:** Real-time drivable road surface segmentation.
- 🔵 **Lane Lines:** Precise lane demarcation masks.

---

## 💡 Key Features & System Architecture
- **Multi-Task Panoptic Neural Network:** Utilizes YOLOPv2 (TorchScript optimized) to process a single joint feature extractor for 3 simultaneous autonomous driving tasks, reducing inference latency.
- **CUDA & FP16 Acceleration:** Automatic half-precision (FP16) inference on CUDA devices for maximum frame rates.
- **Dockerized Environment:** Isolated containerization ensuring zero dependency conflicts (PyTorch, CUDA, OpenCV, TorchVision).
- **Embedded/Edge Ready:** Configured with NVIDIA Container Toolkit for direct host GPU access and X11 IPC socket forwarding for GUI rendering.

---

## 🛠️ Requirements & System Setup

Before getting started, ensure your host system has the following installed:
- **Docker** & Docker Compose
- **NVIDIA Driver** (Compatible with CUDA)
- **NVIDIA Container Toolkit** (`nvidia-container-toolkit` for GPU access inside Docker)
- **X11 Display Server** (Native on Linux / WSL2 configured with VcXsrv)

---

## 🚀 Quick Start & Usage

### 1. Clone the Repository & Grant Permissions
```bash
git clone https://github.com/MaroAvraham/AV_Project.git
cd AV_Project
chmod +x setup.sh run.sh
```

### 2. Download Weights & Dependencies
Run the setup script to fetch pre-trained YOLOPv2 TorchScript weights (`yolopv2.pt`):
```bash
./setup.sh
```

### 3. Build Docker Image
Build the containerized environment with GPU support:
```bash
docker build -t lane-detection .
```

### 4. Run Real-Time Perception Pipeline
Pass any video file to the pipeline:
```bash
./run.sh video_sample.mp4
```

---
