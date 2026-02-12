# ComfyUI VPS – Troubleshooting Notes

Common issues and solutions when deploying ComfyUI on a Windows GPU VPS.

---

## GPU / CUDA Issues

**Problem:** `Torch not compiled with CUDA enabled` or `AssertionError: Torch not compiled with CUDA enabled`  
- **Cause:** PyTorch was installed from default PyPI (CPU-only build) instead of the CUDA build.  
- **Solution:** Run the fix script from the installer folder:
  ```powershell
  .\Fix-TorchCUDA.ps1
  ```
  Or manually (with ComfyUI venv activated):
  ```cmd
  pip uninstall torch torchvision torchaudio -y
  pip install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cu118
  ```
- **If you have no NVIDIA GPU:** Run ComfyUI in CPU mode: `.\Run-ComfyUI.ps1 -CPU`

**Problem:** PyTorch not detecting GPU  
- **Solution:** Ensure CUDA version matches PyTorch build. Reinstall with correct index:
  - CUDA 11.8: `pip install torch --index-url https://download.pytorch.org/whl/cu118`
  - CUDA 12.1: `pip install torch --index-url https://download.pytorch.org/whl/cu121`

**Problem:** `CUDA out of memory`  
- **Solution:** Reduce batch size in workflows, use `--lowvram` flag, or close other GPU apps.

**Problem:** NVIDIA driver not found after install  
- **Solution:** Reboot VPS. If still failing, use DDU in Safe Mode, then reinstall driver. Ensure Windows updates did not replace the driver.

---

## Python / Dependencies

**Problem:** `pip` or `python` not recognized  
- **Solution:** Reinstall Python with "Add to PATH" checked, or use full path: `C:\Users\...\AppData\Local\Programs\Python\Python310\python.exe`

**Problem:** `ModuleNotFoundError` or dependency conflicts  
- **Solution:** Use a fresh virtual environment:
  ```cmd
  python -m venv venv
  venv\Scripts\activate
  pip install -r requirements.txt
  ```

---

## Model Loading

**Problem:** Model not found or wrong format  
- **Solution:** Check folder structure. Checkpoints go in `models/checkpoints/`, LoRAs in `models/loras/`. Use `.safetensors` or `.ckpt` as expected by ComfyUI.

**Problem:** Model loads but generation fails  
- **Solution:** Verify model is compatible with your ComfyUI version. Update ComfyUI and custom nodes if needed.

---

## Network / Remote Access

**Problem:** Cannot access ComfyUI from browser  
- **Solution:** Run with `--listen 0.0.0.0`. Add firewall rule for port 8188. Verify VPS security group allows inbound on 8188.

**Problem:** Connection refused or timed out  
- **Solution:** Ensure ComfyUI is running. Check for antivirus or firewall blocking. Try accessing via `localhost:8188` on the VPS first.

---

## Performance

**Problem:** Generation very slow  
- **Solution:** Confirm GPU is used (check ComfyUI console for "Using device: cuda"). Update drivers. Ensure no CPU fallback.

**Problem:** ComfyUI crashes mid-generation  
- **Solution:** Check GPU memory. Reduce resolution or batch size. Update to latest ComfyUI release.

---

*Notes from GPU VPS and ComfyUI deployment projects.*
