# Create model folder structure (also done by Install-ComfyUI.ps1)
# Use this if you need folders before full install

param([string]$BasePath = "C:\ComfyUI")

$folders = @(
    "models\checkpoints",
    "models\loras",
    "models\vae",
    "models\controlnet",
    "models\upscale_models"
)

foreach ($f in $folders) {
    $full = Join-Path $BasePath $f
    New-Item -ItemType Directory -Path $full -Force | Out-Null
    Write-Host "Created: $full"
}
