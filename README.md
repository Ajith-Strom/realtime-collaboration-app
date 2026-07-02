# Install Dependencies (Windows, PowerShell)

This guide shows how to install all Python dependencies using only `setup.ps1` and `requirements.txt`.

## Prerequisites
- Windows 10/11
- Python 3.10–3.12 added to PATH (verify with `python --version`)
- PowerShell execution allowed (the commands below use a temporary bypass)

## Steps
1) Open PowerShell in this folder (Shift + Right‑click → “Open PowerShell window here”).

2) Run the setup script (creates `.venv` and installs from `requirements.txt`):

```powershell
powershell -ExecutionPolicy Bypass -File .\setup.ps1
```

That’s it. The virtual environment `.venv` now contains all required packages.

## Verify installation (optional)
- Check Python inside the venv:

```powershell
.\.venv\Scripts\python.exe --version
```

- Import key packages to confirm:

```powershell
.\.venv\Scripts\python.exe - << 'PY'
import cv2, numpy, mss, PIL, pyaudio
print("Dependencies OK")
PY
```

## Notes
- If your organization blocks script execution, start PowerShell as Administrator and run once:

```powershell
Set-ExecutionPolicy -Scope CurrentUser RemoteSigned
```

- If the `pyaudio` wheel fails to install on your machine, install the correct wheel for your Python version/architecture from a trusted source, or install the Microsoft Visual C++ Redistributable for your system and retry the setup command.

- To reinstall from scratch, you can force a clean venv:

```powershell
powershell -ExecutionPolicy Bypass -File .\setup.ps1 -Force
```

