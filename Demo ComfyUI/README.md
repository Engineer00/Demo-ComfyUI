# Demo ComfyUI – VPS Setup

Use these materials to strengthen your proposal for ComfyUI VPS deployment gigs.

---

## About the VPS

The VPS is **not** created by these scripts. It is a remote Windows server that you or your client must provision from a cloud provider:

- **Azure** – Windows VM with NVIDIA GPU
- **AWS** – EC2 GPU instances (e.g., g4dn)
- **Google Cloud** – GPU-enabled VMs
- **Vultr, DigitalOcean, etc.** – GPU cloud instances

Once you have RDP access to the VPS, use this folder to set up ComfyUI.

---

## What's Included

### Documentation
| File | Use |
|------|-----|
| **COMFYUI_WINDOWS_VPS_SETUP_GUIDE.md** | Attach as proof you can document setup steps. Shows you understand the full workflow. |
| **TROUBLESHOOTING_NOTES.md** | Shows you can resolve common GPU, Python, and model issues independently. |
| **PROJECT_SUMMARY.md** | One-pager describing scope, stack, and deliverables. Use in proposals or as a portfolio snippet. |

### Installer Scripts (runnable automation)
| Folder/File | Use |
|-------------|-----|
| **installer/** | Copy this folder to the VPS and run the scripts |
| **installer/Install-ComfyUI.ps1** | Automated setup: clones ComfyUI, creates venv, installs deps |
| **installer/Run-ComfyUI.ps1** | Start ComfyUI |
| **installer/Check-Prerequisites.ps1** | Verify Git, Python, GPU before installing |

---

## What to Attach When Applying

1. **Setup guide** (PDF or MD) – Export COMFYUI_WINDOWS_VPS_SETUP_GUIDE.md as PDF
2. **Project summary** – Use PROJECT_SUMMARY.md text in your proposal or attach as PDF
3. **Screenshots** (you add these):
   - ComfyUI running with models loaded
   - Terminal showing successful install (python, nvcc, pip)
   - Sample generated image
   - RDP/remote access to VPS

---

## How to Capture Screenshots

1. Set up ComfyUI locally or on a cheap VPS
2. Take screenshots of: ComfyUI UI, command prompt output, one generated image
3. Place in this folder (e.g., `comfyui_screenshot.png`, `terminal_install.png`, `sample_output.png`)
4. Attach 2–3 to your proposal

---

## Converting to PDF

- Open each `.md` file in VS Code or any Markdown viewer
- Use **Print → Save as PDF** (browser or app)
- Or use: https://md2pdf.netlify.app/ or similar tool
