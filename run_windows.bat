@echo off
setlocal
cd /d "%~dp0"
set "PYTHON=%~dp0.venv\Scripts\python.exe"
if not exist "%PYTHON%" (
  echo Setup has not been completed. Run setup_windows.bat first.
  pause
  exit /b 1
)
"%PYTHON%" main.py
if errorlevel 1 (
  echo.
  echo MARK LVI exited with an error. Read the traceback above.
  pause
)
