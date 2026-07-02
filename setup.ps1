Param(
  [switch]$Force
)

$ErrorActionPreference = "Stop"

Write-Host "[SETUP] Creating virtual environment in .venv" -ForegroundColor Cyan
if (Test-Path .venv) {
  if ($Force) {
    Write-Host "[SETUP] Removing existing .venv (Force)" -ForegroundColor Yellow
    Remove-Item -Recurse -Force .venv
  } else {
    Write-Host "[SETUP] .venv already exists. Skipping creation." -ForegroundColor Yellow
  }
}

if (-not (Test-Path .venv)) {
  python -m venv .venv
}

$venvPython = Join-Path (Resolve-Path .venv\Scripts) "python.exe"
$venvPip = Join-Path (Resolve-Path .venv\Scripts) "pip.exe"

Write-Host "[SETUP] Upgrading pip" -ForegroundColor Cyan
& $venvPython -m pip install --upgrade pip wheel setuptools

Write-Host "[SETUP] Installing requirements from requirements.txt" -ForegroundColor Cyan
& $venvPip install -r requirements.txt

Write-Host "[SETUP] Done." -ForegroundColor Green

