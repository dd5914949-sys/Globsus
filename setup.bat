@echo off
REM Run ONCE: connects this folder to your GitHub repository and uploads it.
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\setup.ps1"
