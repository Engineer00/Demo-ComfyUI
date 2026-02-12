# Fix: Reinstall PyTorch with CUDA support
# Use when you see "Torch not compiled with CUDA enabled"
# Run from: Demo ComfyUI\installer or C:\ComfyUI

param(
    [string]$InstallPath = "C:\ComfyUI",
    [string]$CudaVersion = "118"
)

$pipExe = Join-Path $InstallPath "venv\Scripts\pip.exe"
if (!(Test-Path $pipExe)) {
    Write-Host "ComfyUI not found at $InstallPath" -ForegroundColor Red
    exit 1
}

Write-Host "Reinstalling PyTorch with CUDA $CudaVersion support..." -ForegroundColor Cyan
& $pipExe uninstall torch torchvision torchaudio -y
& $pipExe install torch torchvision torchaudio --index-url "https://download.pytorch.org/whl/cu$CudaVersion"
Write-Host "Done. Run ComfyUI again." -ForegroundColor Green
