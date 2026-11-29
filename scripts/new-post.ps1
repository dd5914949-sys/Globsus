# Create a new draft article folder. Started by new-post.bat. Keep this file plain ASCII.
$ErrorActionPreference = "Continue"
$Root = Split-Path -Parent $PSScriptRoot
$Utf8NoBom = New-Object System.Text.UTF8Encoding $false

$title = (Read-Host "Article title").Trim()
if (-not $title) { exit 0 }
$slug = ($title.ToLower() -replace "[^a-z0-9]+", "-").Trim("-")
if ($slug.Length -gt 60) { $slug = $slug.Substring(0, 60).Trim("-") }
$dir = Join-Path $Root "content\posts\$slug"
if (Test-Path $dir) { Write-Host "A post folder called '$slug' already exists." -ForegroundColor Yellow; Read-Host "Press Enter" | Out-Null; exit 1 }
New-Item -ItemType Directory -Path $dir | Out-Null

$now = Get-Date -Format "yyyy-MM-ddTHH:mm:sszzz"
$safeTitle = $title -replace '"', "'"
$text = @"
---
title: "$safeTitle"
slug: "$slug"
description: "One or two sentences, under 160 characters. Google shows this under the title."
date: $now
draft: true
rank: 50
author: "Phoebus Daylight"
categories: ["Daylight basics"]
tags: []
keywords: []
cover: "cover.jpg"
cover_alt: "Describe the cover picture for someone who cannot see it."
cover_caption: ""
cover_brief: "What the cover image should show."
takeaways:
  - "First key point."
  - "Second key point."
sources: []
---

Write the article here in Markdown. Put images in this same folder and add them like this:

{{< img src="figure-1.jpg" alt="What the image shows" caption="Caption under the image" brief="Note to yourself about what to make" >}}
"@
[IO.File]::WriteAllText((Join-Path $dir "index.md"), $text.Replace("`r`n", "`n"), $Utf8NoBom)
Write-Host "Created content\posts\$slug\index.md (draft)" -ForegroundColor Green
Start-Process explorer.exe $dir
Start-Process notepad.exe (Join-Path $dir "index.md")
