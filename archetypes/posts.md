---
title: "{{ replace .File.ContentBaseName "-" " " | title }}"
slug: "{{ .File.ContentBaseName }}"
description: "One or two sentences, under 160 characters. This is what Google shows under the title."
date: {{ .Date }}
draft: true
author: "Phoebus Daylight"
categories: ["Daylight basics"]
tags: []
keywords: []
cover: "cover.jpg"
cover_alt: "Describe the picture for someone who cannot see it."
cover_caption: ""
cover_brief: "What the cover image should show."
takeaways:
  - "First key point."
  - "Second key point."
sources: []
---

Write the article here. Put images in this same folder and add them with:

{{ "{{<" }} img src="figure-1.jpg" alt="..." caption="..." brief="..." {{ ">}}" }}
