# Prerequisites checker for ComfyUI setup
# Run before Install-ComfyUI.ps1

Write-Host "`nComfyUI VPS - Prerequisites Check" -ForegroundColor Cyan
Write-Host "================================" -ForegroundColor Cyan

$allOk = $true

# Git
if (Get-Command git -ErrorAction SilentlyContinue) {
    Write-Host "[OK] Git: $(git --version)" -ForegroundColor Green
} else {
    Write-Host "[MISSING] Git - https://git-scm.com/download/win" -ForegroundColor Red
    $allOk = $false
}

# Python
$pyVer = $null
try { $pyVer = python --version 2>&1 } catch {}
if (-not $pyVer) { try { $pyVer = py -v 2>&1 } catch {} }
if ($pyVer -match "3\.(10|11|12)") {
    Write-Host "[OK] Python: $pyVer" -ForegroundColor Green
} elseif ($pyVer) {
    Write-Host "[WARN] Python: $pyVer (3.10+ recommended)" -ForegroundColor Yellow
} else {
    Write-Host "[MISSING] Python 3.10+ - https://www.python.org/downloads/" -ForegroundColor Red
    $allOk = $false
}

# NVIDIA driver (basic check)
$nvidia = Get-WmiObject Win32_VideoController -ErrorAction SilentlyContinue | Where-Object { $_.Name -match "NVIDIA" }
if ($nvidia) {
    Write-Host "[OK] NVIDIA GPU: $($nvidia.Name)" -ForegroundColor Green
} else {
    Write-Host "[WARN] No NVIDIA GPU detected (or drivers not installed)" -ForegroundColor Yellow
}

# CUDA (if nvcc in path)
if (Get-Command nvcc -ErrorAction SilentlyContinue) {
    Write-Host "[OK] CUDA: $(nvcc --version 2>&1 | Select-Object -First 1)" -ForegroundColor Green
} else {
    Write-Host "[INFO] CUDA: nvcc not in PATH (install CUDA Toolkit if needed)" -ForegroundColor Gray
}

# pip
if (Get-Command pip -ErrorAction SilentlyContinue) {
    Write-Host "[OK] pip: $(pip --version)" -ForegroundColor Green
} else {
    Write-Host "[MISSING] pip (comes with Python)" -ForegroundColor Red
    $allOk = $false
}

Write-Host ""
if ($allOk) {
    Write-Host "Ready to run Install-ComfyUI.ps1" -ForegroundColor Green
} else {
    Write-Host "Fix missing items above, then run Install-ComfyUI.ps1" -ForegroundColor Yellow
}
Write-Host ""
