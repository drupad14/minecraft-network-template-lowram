@echo off
where bash >nul 2>nul
if errorlevel 1 (
  echo Install Git Bash or WSL, then run this file again.
  pause
  exit /b 1
)
bash "%~dp0start-lowram.sh"
pause
