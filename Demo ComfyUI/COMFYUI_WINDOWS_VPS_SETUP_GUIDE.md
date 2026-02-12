# ComfyUI Setup Guide – Windows VPS with GPU

A step-by-step guide for deploying ComfyUI on a Windows Server VPS with NVIDIA GPU support.

---

## Prerequisites

- Windows Server (2019/2022) or Windows 10/11
- NVIDIA GPU (driver-compatible)
- Remote Desktop (RDP) access
- Admin rights on the VPS

---

## Step 1: Install NVIDIA Drivers

1. Download the latest NVIDIA driver from [NVIDIA Driver Downloads](https://www.nvidia.com/Download/index.aspx)
2. Select your GPU model and Windows version
3. Run the installer and complete the setup
4. Reboot the VPS
5. Verify: Open **Device Manager** → Display adapters → Confirm NVIDIA GPU is listed without warnings

---

## Step 2: Install CUDA Toolkit

1. Download CUDA Toolkit from [NVIDIA CUDA](https://developer.nvidia.com/cuda-downloads)
2. For ComfyUI, CUDA 11.8 or 12.x is recommended
3. Run the installer (select Express or Custom as needed)
4. Verify installation:
   ```cmd
   nvcc --version
   ```

---

## Step 3: Install Python

1. Download Python 3.10 or 3.11 from [python.org](https://www.python.org/downloads/)
2. Run installer and check **Add Python to PATH**
3. Verify:
   ```cmd
   python --version
   pip --version
   ```

---

## Step 4: Install ComfyUI

1. Open Command Prompt or PowerShell and create a project folder:
   ```cmd
   mkdir C:\ComfyUI
   cd C:\ComfyUI
   ```

2. Clone ComfyUI:
   ```cmd
   git clone https://github.com/comfyanonymous/ComfyUI.git .
   ```

3. Create and activate a virtual environment:
   ```cmd
   python -m venv venv
   venv\Scripts\activate
   ```

4. Install dependencies:
   ```cmd
   pip install -r requirements.txt
   pip install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cu118
   ```
   *(Use `cu121` if you installed CUDA 12.x)*

---

## Step 5: Add Models

1. Download your model files (checkpoints, LoRAs, etc.)
2. Place them in the correct ComfyUI folders:
   - **Checkpoints**: `ComfyUI\models\checkpoints\`
   - **LoRAs**: `ComfyUI\models\loras\`
   - **VAE**: `ComfyUI\models\vae\`
   - **ControlNet**: `ComfyUI\models\controlnet\`

---

## Step 6: Run ComfyUI

1. From the ComfyUI folder with venv activated:
   ```cmd
   python main.py --listen 0.0.0.0
   ```

2. Access the web UI at: `http://YOUR_VPS_IP:8188`

3. To run in background (optional): use nssm or Windows Task Scheduler

---

## Remote Access Notes

- Ensure Windows Firewall allows inbound port 8188
- Use RDP for initial setup; use the web UI for normal workflows
- Consider a reverse proxy (e.g., Nginx) if you need HTTPS

---

## About the VPS

The VPS is a remote Windows server you or your client provisions from a cloud provider (e.g., Azure, AWS, Google Cloud, Vultr, DigitalOcean). This guide does not create the VPS. You need:

1. An existing Windows VPS with GPU (or provision one from a provider)
2. RDP credentials to log in
3. Then run this setup on that VPS

---

*Guide prepared for GPU VPS deployment projects.*
