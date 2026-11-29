@echo off
REM Choose which articles go live on blog.phoebusdaylight.com, then upload to GitHub.
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\publish.ps1"
