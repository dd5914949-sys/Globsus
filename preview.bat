@echo off
REM Shows the blog on this computer at http://localhost:1313, drafts included. Needs Hugo.
cd /d "%~dp0"
where hugo >nul 2>nul
if errorlevel 1 (
  echo Hugo is not installed. Install it with:  winget install Hugo.Hugo.Extended
  echo Then close this window and run preview.bat again.
  pause
  exit /b 1
)
start "" http://localhost:1313
hugo server -D --disableFastRender
