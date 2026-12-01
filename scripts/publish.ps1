# Phoebus Daylight blog - choose which articles go live, then upload to GitHub.
# Started by publish.bat. Keep this file plain ASCII (Windows PowerShell 5.1).

$ErrorActionPreference = "Continue"
$Root = Split-Path -Parent $PSScriptRoot
Set-Location $Root
$Utf8NoBom = New-Object System.Text.UTF8Encoding $false
$SiteUrl = "https://blog.phoebusdaylight.com"

function Say($text, $color = "Gray") { Write-Host $text -ForegroundColor $color }
function Pause-End { Write-Host ""; Read-Host "Press Enter to close" | Out-Null }

# --- checks -------------------------------------------------------------
if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
  Say "Git is not installed. Install it from https://git-scm.com/download/win and run this again." Red
  Pause-End; exit 1
}
if (-not (Test-Path (Join-Path $Root ".git"))) {
  Say "This folder is not connected to GitHub yet. Run setup.bat first." Yellow
  Pause-End; exit 1
}

Say "Getting the latest version from GitHub..." DarkGray
git pull --rebase --autostash --quiet
if ($LASTEXITCODE -ne 0) { Say "Could not pull from GitHub (offline?). Carrying on with your local copy." Yellow }

# --- read posts ---------------------------------------------------------
function Get-Field($fm, $name) {
  $m = [regex]::Match($fm, "(?m)^" + $name + ":\s*(.*?)\s*$")
  if ($m.Success) { return $m.Groups[1].Value.Trim('"').Trim("'") } else { return "" }
}

function Read-Posts {
  $list = @()
  $dirs = Get-ChildItem -Path (Join-Path $Root "content\posts") -Directory
  foreach ($dir in $dirs) {
    $file = Join-Path $dir.FullName "index.md"
    if (-not (Test-Path $file)) { continue }
    $text = [IO.File]::ReadAllText($file, [Text.Encoding]::UTF8)
    $fmMatch = [regex]::Match($text, "(?s)^\s*---\r?\n(.*?)\r?\n---")
    if (-not $fmMatch.Success) { continue }
    $fm = $fmMatch.Groups[1].Value
    $rank = Get-Field $fm "rank"; if (-not $rank) { $rank = "99" }
    $slug = Get-Field $fm "slug"; if (-not $slug) { $slug = $dir.Name }

    # images the post refers to
    $imgs = @()
    $cover = Get-Field $fm "cover"; if ($cover) { $imgs += $cover }
    foreach ($m in [regex]::Matches($text, '\{\{<\s*img\s+src="([^"]+)"')) { $imgs += $m.Groups[1].Value }
    $missing = @()
    foreach ($img in $imgs) { if (-not (Test-Path (Join-Path $dir.FullName $img))) { if ($img -like "cover.*" -and (Get-ChildItem -Path $dir.FullName -Filter "cover.*" -File | Where-Object { $_.Extension -match "^\.(jpg|jpeg|png|webp)$" })) { continue }; $missing += $img } }

    # links to other posts, e.g. (/sda-ase-lux-explained/)
    $links = @()
    foreach ($m in [regex]::Matches($text, '\]\(/([a-z0-9\-]+)/\)')) {
      if ($links -notcontains $m.Groups[1].Value) { $links += $m.Groups[1].Value }
    }

    $list += [pscustomobject]@{
      Folder  = $dir.Name
      File    = $file
      Title   = Get-Field $fm "title"
      Slug    = $slug
      Draft   = ((Get-Field $fm "draft") -eq "true")
      Outline = ((Get-Field $fm "outline") -eq "true")
      Rank    = [int]$rank
      Images  = $imgs
      Missing = $missing
      Links   = $links
    }
  }
  return @($list | Sort-Object Rank, Title)
}

function Show-Posts($posts) {
  Write-Host ""
  Say "  #   STATUS     IMAGES   TITLE" White
  Say "  --  ---------  -------  -----------------------------------------------" DarkGray
  $i = 1
  foreach ($p in $posts) {
    if (-not $p.Draft) { $status = "LIVE     "; $c = "Green" }
    elseif ($p.Outline) { $status = "OUTLINE  "; $c = "DarkYellow" }
    else { $status = "DRAFT    "; $c = "Yellow" }
    $have = $p.Images.Count - $p.Missing.Count
    $imgText = ("{0}/{1}" -f $have, $p.Images.Count).PadRight(7)
    $title = $p.Title; if ($title.Length -gt 70) { $title = $title.Substring(0, 67) + "..." }
    Write-Host ("  {0}  " -f ($i.ToString().PadLeft(2))) -NoNewline
    Write-Host $status -ForegroundColor $c -NoNewline
    Write-Host ("  {0}  {1}" -f $imgText, $title)
    $i++
  }
  Write-Host ""
}

function Set-Draft($post, [bool]$draft) {
  $text = [IO.File]::ReadAllText($post.File, [Text.Encoding]::UTF8)
  if ($draft) {
    $text = [regex]::Replace($text, "(?m)^draft:\s*false\s*$", "draft: true", 1)
  } else {
    $text = [regex]::Replace($text, "(?m)^draft:\s*true\s*$", "draft: false", 1)
    $now = Get-Date -Format "yyyy-MM-ddTHH:mm:sszzz"
    $text = [regex]::Replace($text, "(?m)^date:.*$", "date: $now", 1)
  }
  [IO.File]::WriteAllText($post.File, $text, $Utf8NoBom)
}

function Parse-Numbers($s, $max) {
  $nums = @()
  foreach ($part in ($s -split "[,\s]+")) {
    if ($part -match "^(\d+)-(\d+)$") { $nums += [int]$Matches[1]..[int]$Matches[2] }
    elseif ($part -match "^\d+$") { $nums += [int]$part }
  }
  return @($nums | Where-Object { $_ -ge 1 -and $_ -le $max } | Select-Object -Unique)
}

function Upload($message) {
  git add -A
  git diff --cached --quiet
  if ($LASTEXITCODE -eq 0) { Say "Nothing has changed, so there is nothing to upload." Yellow; return }
  git commit -m $message --quiet
  Say "Uploading to GitHub..." DarkGray
  git push --quiet
  if ($LASTEXITCODE -ne 0) {
    Say "Upload failed. Check your internet connection or GitHub sign-in, then run publish.bat again." Red
    return
  }
  Say "Uploaded. GitHub rebuilds the site in about 1-2 minutes." Green
  Say "Watch progress: your repository > Actions tab." DarkGray
}

# --- main menu ----------------------------------------------------------
Say ""
Say "  PHOEBUS DAYLIGHT BLOG - PUBLISH" White
Say "  Only LIVE articles appear on $SiteUrl" DarkGray

while ($true) {
  $posts = Read-Posts
  Show-Posts $posts
  Say "  Type the numbers to PUBLISH (example: 1 3 5  or  1-3)" White
  Say "  U + numbers  = take offline again (example: U 2)" Gray
  Say "  S            = upload other edits (typos fixed, images added)" Gray
  Say "  P            = preview the blog on this computer (needs Hugo)" Gray
  Say "  Q            = quit" Gray
  $choice = (Read-Host "  Your choice").Trim()
  if ($choice -eq "") { continue }

  if ($choice -match "^[Qq]") { break }

  if ($choice -match "^[Pp]$") {
    if (Get-Command hugo -ErrorAction SilentlyContinue) {
      Say "Starting preview at http://localhost:1313  (drafts included; close the new window to stop)" Green
      Start-Process "http://localhost:1313"
      Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$Root'; hugo server -D --disableFastRender"
    } else {
      Say "Hugo is not installed. Install it with:  winget install Hugo.Hugo.Extended" Yellow
    }
    continue
  }

  if ($choice -match "^[Ss]$") {
    $msg = Read-Host "  Short note about what you changed (Enter for 'Update articles')"
    if (-not $msg) { $msg = "Update articles" }
    Upload $msg
    continue
  }

  $unpublish = $false
  if ($choice -match "^[Uu]\s*(.*)$") { $unpublish = $true; $choice = $Matches[1] }
  $nums = Parse-Numbers $choice $posts.Count
  if ($nums.Count -eq 0) { Say "  I didn't understand that. Try again." Yellow; continue }

  $selected = @($nums | ForEach-Object { $posts[$_ - 1] })
  $changed = @()

  foreach ($p in $selected) {
    if ($unpublish) {
      if ($p.Draft) { Say "  '$($p.Title)' is already offline." DarkGray; continue }
      Set-Draft $p $true; $changed += $p; Say "  Taken offline: $($p.Title)" Yellow
      continue
    }
    if (-not $p.Draft) { Say "  '$($p.Title)' is already live." DarkGray; continue }

    if ($p.Outline) {
      Say "  WARNING: '$($p.Title)' is still an OUTLINE, not a finished article." Red
      Say "  Remove the line 'outline: true' once it is written." Red
      $ok = Read-Host "  Publish it anyway? (y/N)"
      if ($ok -notmatch "^[Yy]") { continue }
    }
    if ($p.Missing.Count -gt 0) {
      Say "  Note: '$($p.Title)' is missing these images (they will simply not show):" Yellow
      $p.Missing | ForEach-Object { Say "     - $($p.Folder)\$_" Yellow }
      $ok = Read-Host "  Publish without them? (Y/n)"
      if ($ok -match "^[Nn]") { continue }
    }
    $liveSlugs = @($posts | Where-Object { -not $_.Draft } | ForEach-Object { $_.Slug }) + @($selected | ForEach-Object { $_.Slug })
    $broken = @($p.Links | Where-Object { $liveSlugs -notcontains $_ })
    if ($broken.Count -gt 0) {
      Say "  Note: this article links to articles that are not live yet:" Yellow
      $broken | ForEach-Object { Say "     - /$_/" Yellow }
      Say "  Those links will not work until you publish them too." Yellow
      $ok = Read-Host "  Publish anyway? (Y/n)"
      if ($ok -match "^[Nn]") { continue }
    }
    Set-Draft $p $false; $changed += $p
    Say "  Ready to go live: $($p.Title)" Green
  }

  if ($changed.Count -eq 0) { continue }
  $verb = $(if ($unpublish) { "Unpublish" } else { "Publish" })
  $titles = ($changed | ForEach-Object { $_.Title }) -join "; "
  Upload ("{0}: {1}" -f $verb, $titles)
  if (-not $unpublish) {
    $changed | ForEach-Object { Say ("  Live soon at {0}/{1}/" -f $SiteUrl, $_.Slug) Cyan }
  }
}
