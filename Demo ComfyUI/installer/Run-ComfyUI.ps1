# Run ComfyUI
# Usage: .\Run-ComfyUI.ps1
# Optional: .\Run-ComfyUI.ps1 -LowVRAM  (for GPUs with limited memory)

param(
    [string]$InstallPath = "",
    [switch]$LowVRAM,
    [switch]$Background,
    [switch]$CPU,      # Force CPU mode (overrides auto-detect)
    [switch]$ForceGPU  # Force GPU mode (overrides auto-detect, skip --cpu)
)

if ([string]::IsNullOrEmpty($InstallPath)) {
    $InstallPath = $PSScriptRoot
    if ([string]::IsNullOrEmpty($InstallPath)) { $InstallPath = "C:\ComfyUI" }
}

$ErrorActionPreference = "Stop"

$pythonExe = Join-Path $InstallPath "venv\Scripts\python.exe"
$mainPy = Join-Path $InstallPath "main.py"

# If run from installer folder, try default install path
if (!(Test-Path $pythonExe) -and $InstallPath -like "*installer*") {
    $InstallPath = "C:\ComfyUI"
    $pythonExe = Join-Path $InstallPath "venv\Scripts\python.exe"
    $mainPy = Join-Path $InstallPath "main.py"
}

if (!(Test-Path $pythonExe)) {
    Write-Host "ComfyUI not installed. Run Install-ComfyUI.ps1 first." -ForegroundColor Red
    exit 1
}

if (!(Test-Path $mainPy)) {
    Write-Host "ComfyUI main.py not found at $InstallPath" -ForegroundColor Red
    exit 1
}

# Auto-detect GPU (NVIDIA) unless overridden
$useCpuMode = $false
if ($CPU) {
    $useCpuMode = $true
} elseif (-not $ForceGPU) {
    $hasNvidiaGpu = $false
    try {
        $gpu = Get-WmiObject Win32_VideoController -ErrorAction SilentlyContinue | Where-Object { $_.Name -match "NVIDIA" }
        $hasNvidiaGpu = ($null -ne $gpu)
    } catch {}
    if (-not $hasNvidiaGpu) {
        $useCpuMode = $true
    }
}

Write-Host "Starting ComfyUI..." -ForegroundColor Cyan
if ($useCpuMode) {
    Write-Host "Mode: CPU (no GPU detected or -CPU specified)" -ForegroundColor Yellow
} else {
    Write-Host "Mode: GPU" -ForegroundColor Green
}
Write-Host "Access at: http://localhost:8188" -ForegroundColor Green
Write-Host "Press Ctrl+C to stop`n" -ForegroundColor Gray

Set-Location $InstallPath

$args = @("main.py", "--listen", "0.0.0.0")
if ($LowVRAM) { $args += "--lowvram" }
if ($useCpuMode) { $args += "--cpu" }

& $pythonExe $args
