@echo off
setlocal
cd /d "%~dp0"
echo ==========================================
echo MARK LVI - Windows setup
echo ==========================================
py -3.11 --version >nul 2>&1
if errorlevel 1 (
  echo Python 3.11 was not found.
  echo Install Python 3.11 64-bit, then run this file again.
  pause
  exit /b 1
)
if not exist ".venv\Scripts\python.exe" (
  py -3.11 -m venv .venv
  if errorlevel 1 goto fail
)
".venv\Scripts\python.exe" -m pip install --upgrade pip
if errorlevel 1 goto fail
".venv\Scripts\python.exe" setup.py
if errorlevel 1 goto fail
echo.
echo Setup complete. Now double-click run_windows.bat
pause
exit /b 0
:fail
echo.
echo Setup failed. Read the error above, check internet access and Python version.
pause
exit /b 1
