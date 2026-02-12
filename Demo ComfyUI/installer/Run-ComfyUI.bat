@echo off
REM Run ComfyUI with auto GPU/CPU detection
REM Uses Run-ComfyUI.ps1 when available, else runs python directly
set "SCRIPT_DIR=%~dp0"
set "SCRIPT_DIR=%SCRIPT_DIR:~0,-1%"

if exist "%SCRIPT_DIR%\Run-ComfyUI.ps1" (
    powershell -ExecutionPolicy Bypass -File "%SCRIPT_DIR%\Run-ComfyUI.ps1" %*
) else if exist "%SCRIPT_DIR%\venv\Scripts\python.exe" (
    echo Starting ComfyUI...
    echo Access at: http://localhost:8188
    "%SCRIPT_DIR%\venv\Scripts\python.exe" "%SCRIPT_DIR%\main.py" --listen 0.0.0.0
) else (
    echo ComfyUI not installed. Run Install-ComfyUI.ps1 first.
)
pause
