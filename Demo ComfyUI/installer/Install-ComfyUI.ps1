# ComfyUI Windows VPS Setup Script
# Run as Administrator for full automation
# Usage: .\Install-ComfyUI.ps1 -InstallPath "C:\ComfyUI" -CudaVersion "118"

param(
    [string]$InstallPath = "C:\ComfyUI",
    [string]$CudaVersion = "118",  # "118" for CUDA 11.8, "121" for CUDA 12.1
    [switch]$SkipPythonCheck,
    [switch]$AddFirewallRule,
    [switch]$ForceCPU,   # Override: install CPU PyTorch even if GPU detected
    [switch]$ForceGPU    # Override: install CUDA PyTorch even if no GPU detected
)

$ErrorActionPreference = "Stop"

function Write-Step { param($msg) Write-Host "`n==> $msg" -ForegroundColor Cyan }
function Write-Ok { param($msg) Write-Host "  [OK] $msg" -ForegroundColor Green }
function Write-Warn { param($msg) Write-Host "  [WARN] $msg" -ForegroundColor Yellow }

# Step 1: Check prerequisites
Write-Step "Checking prerequisites..."

# Check Git
if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Warn "Git not found. Install from https://git-scm.com/download/win"
    exit 1
}
Write-Ok "Git found: $(git --version)"

# Check Python
$pythonCmd = $null
if (-not $SkipPythonCheck) {
    $pythonCmd = Get-Command python -ErrorAction SilentlyContinue
    if (-not $pythonCmd) {
        $pythonCmd = Get-Command py -ErrorAction SilentlyContinue
    }
    if (-not $pythonCmd) {
        Write-Warn "Python 3.10+ not found. Install from https://www.python.org/downloads/"
        Write-Host "  Run again with -SkipPythonCheck after installing Python."
        exit 1
    }
    Write-Ok "Python found: $(python --version 2>&1)"
}

# Create install directory
Write-Step "Creating install directory: $InstallPath"
if (!(Test-Path $InstallPath)) {
    New-Item -ItemType Directory -Path $InstallPath -Force | Out-Null
    Write-Ok "Created $InstallPath"
} else {
    Write-Ok "Directory exists"
}

Set-Location $InstallPath

# Clone ComfyUI
$comfyRepo = "https://github.com/comfyanonymous/ComfyUI.git"
if (Test-Path ".git") {
    Write-Step "ComfyUI already cloned. Pulling latest..."
    git pull
} else {
    Write-Step "Cloning ComfyUI..."
    git clone $comfyRepo .
}
Write-Ok "ComfyUI repository ready"

# Create virtual environment
Write-Step "Creating Python virtual environment..."
if (Test-Path "venv") {
    Write-Warn "venv exists. Skipping creation."
} else {
    python -m venv venv
    Write-Ok "Virtual environment created"
}

# Detect GPU (NVIDIA)
$hasNvidiaGpu = $false
try {
    $gpu = Get-WmiObject Win32_VideoController -ErrorAction SilentlyContinue | Where-Object { $_.Name -match "NVIDIA" }
    $hasNvidiaGpu = ($null -ne $gpu)
} catch {}

$useCuda = $hasNvidiaGpu -and (-not $ForceCPU)
if ($ForceGPU) { $useCuda = $true }

if ($useCuda) {
    Write-Ok "NVIDIA GPU detected: $($gpu.Name). Installing PyTorch with CUDA $CudaVersion..."
} else {
    if ($ForceCPU) {
        Write-Ok "ForceCPU specified. Installing PyTorch (CPU-only)..."
    } else {
        Write-Warn "No NVIDIA GPU detected. Installing PyTorch (CPU-only). Use -ForceGPU to override."
    }
}

# Activate and install dependencies
Write-Step "Installing dependencies (this may take several minutes)..."
& "$InstallPath\venv\Scripts\pip.exe" install --upgrade pip 2>$null
& "$InstallPath\venv\Scripts\pip.exe" install -r "$InstallPath\requirements.txt"

if ($useCuda) {
    & "$InstallPath\venv\Scripts\pip.exe" install torch torchvision torchaudio --index-url "https://download.pytorch.org/whl/cu$CudaVersion" --force-reinstall
} else {
    & "$InstallPath\venv\Scripts\pip.exe" install torch torchvision torchaudio --force-reinstall
}
Write-Ok "Dependencies installed"

# Create model folders
Write-Step "Creating model folder structure..."
$modelDirs = @("models\checkpoints", "models\loras", "models\vae", "models\controlnet", "models\upscale_models")
foreach ($dir in $modelDirs) {
    $fullPath = Join-Path $InstallPath $dir
    if (!(Test-Path $fullPath)) {
        New-Item -ItemType Directory -Path $fullPath -Force | Out-Null
    }
}
Write-Ok "Model folders created"

# Copy run scripts to install directory (they use PSScriptRoot / %~dp0 so path is automatic)
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
Copy-Item (Join-Path $scriptDir "Run-ComfyUI.ps1") $InstallPath -Force -ErrorAction SilentlyContinue
Copy-Item (Join-Path $scriptDir "Run-ComfyUI.bat") $InstallPath -Force -ErrorAction SilentlyContinue

# Add firewall rule
if ($AddFirewallRule) {
    Write-Step "Adding firewall rule for port 8188..."
    try {
        New-NetFirewallRule -DisplayName "ComfyUI" -Direction Inbound -LocalPort 8188 -Protocol TCP -Action Allow -ErrorAction SilentlyContinue
        Write-Ok "Firewall rule added"
    } catch {
        Write-Warn "Could not add firewall rule. You may need to allow port 8188 manually."
    }
}

Write-Host "`n========================================" -ForegroundColor Green
Write-Host "  ComfyUI setup complete!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host "`nNext steps:"
Write-Host "  1. Place your model files in: $InstallPath\models\checkpoints\ (and loras, vae, etc.)"
Write-Host "  2. Run: .\Run-ComfyUI.ps1"
Write-Host "  3. Access at: http://YOUR_IP:8188"
Write-Host ""
