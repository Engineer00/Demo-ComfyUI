# ComfyUI Installer Scripts

Automated setup for ComfyUI on Windows VPS with GPU.

---

## Prerequisites (manual)

1. **NVIDIA drivers** – Install from [nvidia.com/drivers](https://www.nvidia.com/Download/index.aspx)
2. **CUDA Toolkit** – [CUDA 11.8](https://developer.nvidia.com/cuda-11-8-0-download-archive) or [CUDA 12.1](https://developer.nvidia.com/cuda-downloads)
3. **Python 3.10+** – [python.org](https://www.python.org/downloads/) – check "Add to PATH"
4. **Git** – [git-scm.com](https://git-scm.com/download/win)

---

## Usage

### 1. Run installer (PowerShell as Administrator)

```powershell
cd path\to\Demo ComfyUI\installer
.\Install-ComfyUI.ps1 -InstallPath "C:\ComfyUI" -CudaVersion "118" -AddFirewallRule
```

**Auto-detect:** The installer detects NVIDIA GPU and installs CUDA PyTorch if found, otherwise CPU PyTorch.

**Parameters:**
- `-InstallPath` – Where to install (default: C:\ComfyUI)
- `-CudaVersion` – "118" for CUDA 11.8, "121" for CUDA 12.1
- `-AddFirewallRule` – Allow port 8188 in Windows Firewall
- `-SkipPythonCheck` – Skip Python version check
- `-ForceCPU` – Install CPU PyTorch even if GPU detected
- `-ForceGPU` – Install CUDA PyTorch even if no GPU detected

### 2. Add models

Place your files in:
- `C:\ComfyUI\models\checkpoints\` – main models
- `C:\ComfyUI\models\loras\` – LoRAs
- `C:\ComfyUI\models\vae\` – VAE files

### 3. Run ComfyUI

**Auto-detect:** Run script auto-detects NVIDIA GPU and uses GPU or CPU mode accordingly.

**Option A – PowerShell (auto GPU/CPU):**
```powershell
C:\ComfyUI\Run-ComfyUI.ps1
```

**Option B – Batch file:**
```cmd
C:\ComfyUI\Run-ComfyUI.bat
```

**Option C – Force CPU mode:**
```powershell
C:\ComfyUI\Run-ComfyUI.ps1 -CPU
```

**Option D – Low VRAM GPU:**
```powershell
C:\ComfyUI\Run-ComfyUI.ps1 -LowVRAM
```

### 4. Access

Open: `http://YOUR_VPS_IP:8188`

---

## Files

| File | Purpose |
|------|---------|
| Install-ComfyUI.ps1 | Main installer – clones repo, venv, dependencies |
| Run-ComfyUI.ps1 | Start ComfyUI |
| Run-ComfyUI.bat | Same, for double-click or cmd |
