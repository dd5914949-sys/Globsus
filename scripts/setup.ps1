# One-time setup: connect this folder to your GitHub repository and upload it.
# Started by setup.bat. Keep this file plain ASCII.

$ErrorActionPreference = "Continue"
$Root = Split-Path -Parent $PSScriptRoot
Set-Location $Root
function Say($t, $c = "Gray") { Write-Host $t -ForegroundColor $c }

Say ""
Say "  PHOEBUS DAYLIGHT BLOG - ONE-TIME SETUP" White
Say ""

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
  Say "Git is not installed. Install it from https://git-scm.com/download/win" Red
  Say "(or run:  winget install Git.Git ), then run setup.bat again." Red
  Read-Host "Press Enter to close" | Out-Null; exit 1
}

# Who you are (needed for git commits)
$name = git config --global user.name
$mail = git config --global user.email
if (-not $name) { $name = Read-Host "Your name (for the GitHub history)"; git config --global user.name "$name" }
if (-not $mail) { $mail = Read-Host "Your GitHub email"; git config --global user.email "$mail" }

Say ""
Say "Step 1. On github.com, create a NEW EMPTY repository (no README), for example 'phoebus-blog'." White
Say "        Copy its address. It looks like: https://github.com/YOUR-NAME/phoebus-blog.git" Gray
$url = (Read-Host "Paste the repository address here").Trim()
if (-not $url) { Say "No address given. Nothing changed." Yellow; Read-Host "Press Enter to close" | Out-Null; exit 1 }

if (-not (Test-Path (Join-Path $Root ".git"))) {
  git init --quiet
  git checkout -b main --quiet 2>$null
}
git remote remove origin 2>$null
git remote add origin $url

git add -A
git commit -m "Set up Phoebus Daylight blog" --quiet
git branch -M main
Say "Uploading to GitHub (a sign-in window may open the first time)..." DarkGray
git push -u origin main
if ($LASTEXITCODE -ne 0) {
  Say "Upload failed. Check the address and that you are signed in to GitHub, then run setup.bat again." Red
  Read-Host "Press Enter to close" | Out-Null; exit 1
}

Say ""
Say "Uploaded. Now finish these steps once (see README.md for pictures-free detail):" Green
Say "  2. GitHub repo > Settings > Pages > Source: choose 'GitHub Actions'." White
Say "  3. Same page > Custom domain: blog.phoebusdaylight.com > Save." White
Say "  4. In Cloudflare DNS for phoebusdaylight.com add:" White
Say "       Type CNAME   Name blog   Target YOUR-GITHUB-NAME.github.io   Proxy: DNS only (grey cloud)" Gray
Say "  5. Back in GitHub Pages, tick 'Enforce HTTPS' once it becomes available (can take up to an hour)." White
Say ""
Say "After that, use publish.bat whenever you want to put articles live." Cyan
Read-Host "Press Enter to close" | Out-Null
