@echo off
REM Creates a new draft article folder and opens it.
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\new-post.ps1"
