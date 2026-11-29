---
title: "The computational feedback loop: connecting daylight analysis to Rhino, Grasshopper and APIs"
slug: "computational-design-feedback-loop"
seo_title: "Daylight Feedback Loops in Rhino, Grasshopper and Cloud APIs"
description: "How parametric models, simulation and cloud APIs connect into one fast loop, what each link does, and the five mistakes that quietly break results."
date: 2026-11-28T09:00:00-05:00
draft: true
rank: 4
author: "Phoebus Daylight"
categories: ["Computational design"]
tags: ["Rhino", "Grasshopper", "parametric design", "API", "Ladybug Tools", "workflow"]
keywords: ["daylight analysis Rhino", "Grasshopper daylight workflow", "parametric daylight analysis", "cloud daylight simulation API", "computational design feedback loop", "Ladybug Honeybee daylight"]
cover: "cover.jpg"
cover_alt: "A Rhino viewport showing a building model whose floor plates are coloured with a daylight map, next to a simple parametric slider panel."
cover_caption: "The loop in one picture: change the model, see the light, change it again. [Replace with your real screenshot.]"
cover_brief: "1600×900. Screenshot-style composite: Rhino viewport (dark UI) with a floor coloured on the Phoebus lux scale, and beside it a small panel of 2–3 sliders (window head height, plan depth, shade depth). Use your own screenshot; crop out unrelated UI. No third-party logos."
takeaways:
  - "A feedback loop has five links: model, translate, simulate, return, decide. The slowest link sets the pace."
  - "Under a few minutes per loop, designers explore. Overnight, they only verify."
  - "Most bad results come from the model, not the engine: open geometry, wrong normals, wrong north, wrong units, default materials."
  - "APIs let the simulation live on a fast remote computer while you stay in your own modelling tool."
sources:
  - title: "Ladybug Tools: Honeybee"
    url: "https://ladybug.tools/honeybee.html"
  - title: "Novatr: using Grasshopper and Ladybug Tools for building performance optimization"
    url: "https://www.novatr.com/blog/how-to-use-grasshopper-ladybug-tools-for-building-performance-optimization"
  - title: "TU Delft Digipedia: Honeybee daylight simulation tutorial"
    url: "https://digipedia.tudelft.nl/tutorial/honeybee-daylight-simulation/"
  - title: "eScholarship: integrating parametric, energy and daylight simulation in early design (challenges of interoperability)"
    url: "https://escholarship.org/content/qt4156s6cc/qt4156s6cc.pdf"
  - title: "TU Delft: Rhino Compute and web-based daylight simulation workflows"
    url: "https://repository.tudelft.nl/file/File_6e80bdf8-3df8-42fa-aca6-608f28ab03c4"
---

Every designer knows the feeling of a good feedback loop. You move a slider, the model updates, and you immediately see whether it helped. Sketching works like that. So does a physical model under a lamp.

Daylight analysis traditionally didn't. You exported a model, waited hours or days, and got a PDF. By the time it arrived, the design had moved on. This article explains how computational tools close that gap, link by link, and where the loop most often breaks.

## The five links in the loop

Any daylight feedback loop, whatever the software, has the same five parts:

1. **Model:** the geometry you design with, in Rhino, Grasshopper, Revit or Archicad.
2. **Translate:** turning that geometry into something a lighting simulation understands: surfaces with materials, glass with its light transmission, a grid of measuring points, the site location and north direction.
3. **Simulate:** calculating how light from the sky and sun reaches each point.
4. **Return:** bringing results back as numbers and colours you can see on the model.
5. **Decide:** you look, change something, and go round again.

{{< img src="five-links.png" alt="A loop diagram with five labelled steps: model, translate, simulate, return, decide." caption="The feedback loop. The slowest link sets the pace of the whole thing." brief="Loop diagram, 1600×800, paper #F6F2EA. Five steps around a circle with gold-on-paper #8C5A14 arrows: Model → Translate → Simulate → Return → Decide. Under each, one short line (e.g. 'Rhino / BIM', 'surfaces, glass, grid, north', 'sky + sun', 'colours on the model', 'change one thing'). Fraunces headings, Inter text." >}}

The pace of the loop is set by its slowest link. If translation means a day of cleaning up a model by hand, fast simulation doesn't help. If simulation takes overnight, a slick interface doesn't help either.

## Why loop time changes how people design

There's a practical threshold. When a loop takes a few minutes, designers use it to **explore**: they try the odd idea, the extra option, the "what if we flipped it?". When a loop takes hours or overnight, they use it to **verify**: one run per milestone, just to check.

Exploration is where design value comes from, which is why so much effort in computational design goes into shortening the loop. (Our article on [design iteration](/design-iteration-engine/) covers how to structure that exploration.)

## The parametric approach: Rhino and Grasshopper

Grasshopper is a visual programming environment inside Rhino. Instead of drawing a building once, you describe it as a set of rules and sliders: plan depth, window head height, shade depth. Change a slider and the geometry rebuilds.

For environmental analysis, the best-known toolkit is **Ladybug Tools**, a free, open-source collection of plugins for Rhino and Grasshopper. Its **Honeybee** plugin builds daylight and energy models from Grasshopper geometry and connects them to validated simulation engines. Because the analysis lives on the same canvas as the geometry, a change to a slider can flow straight through to a new daylight result. TU Delft's Digipedia has a good intermediate tutorial if you want to learn the workflow from scratch.

The strength of this approach is control: you decide every setting. The cost is expertise and computing time. Annual daylight runs on a laptop can be slow, and the setup needs someone who understands both the geometry and the simulation settings. Research on integrating parametric, energy and daylight tools in early design keeps returning to the same obstacles: interoperability between tools, and the effort needed to build models that are valid for simulation.

## The API approach: simulate somewhere faster

An **API** (application programming interface) is a way for one program to ask another to do something. For daylight, it means your modelling tool, or a small script, sends the geometry to a remote service, the service runs the simulation on fast computers, and the results come back.

This changes the economics of the loop:

- **Your laptop stays free.** Heavy annual runs happen on a server built for them.
- **Many options can run at once.** Ten design variants don't have to wait in a queue on one machine.
- **The same engine and settings every time.** That matters when you compare options or share results across a team.

The trade-off is that you depend on the service: its file formats, its settings, its limits and how it handles your data. Ask where your model is processed and how long it's kept.

{{< img src="api-diagram.png" alt="A diagram showing a laptop with Rhino sending a model to a cloud service and receiving a coloured daylight map back." caption="With an API, the model leaves your desk, the heavy calculation happens on a fast remote computer, and the light map comes back to your viewport." brief="Simple diagram, 1600×700, paper #F6F2EA: left a laptop with a building outline, arrow 'model (IFC / .3dm)' to a rounded box 'remote simulation', arrow back 'light map + scores'. Brand charcoal and gold only, no cloud clip-art or vendor logos." >}}

## Five mistakes that quietly break results

Most bad daylight results are not the engine's fault. They come from the model. Check these before trusting any number:

1. **Open or leaky geometry.** Gaps between walls and ceilings let light in where none should be. A room that isn't closed is a room with a skylight you didn't draw.
2. **Glass modelled wrongly.** Glazing as solid boxes, two overlapping glass surfaces, or glass with the wrong light transmission can halve or double the light.
3. **North in the wrong place.** If the model's north doesn't match the site, the sun comes from the wrong side and every year-round result is wrong. Check it once per project, and again after any rotation.
4. **Units.** A model drawn in millimetres but read as metres is a thousand times too big. Results may look plausible and be meaningless.
5. **Default materials.** A black floor, white walls and a dark ceiling give very different results from the reverse. Interior reflectance matters more than most people expect. Write down what you assumed.

{{< note title="A quick sanity test" >}}
Before comparing options, run one simple box room with one window and check the light pattern makes sense: brightest by the window, fading towards the back, sun patch on the floor in the right direction for the time of day. If the box looks wrong, the real model will too.
{{< /note >}}

## Where Phoebus fits today

Phoebus runs the simulation on our servers, so the heavy work happens off your laptop. Today you upload an **IFC from Revit or Archicad, or a Rhino .3dm file**, and see light levels on every floor in minutes, with year-round sDA and ASE available with an account and a weather file.

We are working on a tighter connection to modelling tools, so results can come back to the model without a manual upload. It isn't released yet, and Phoebus does not plug into Grasshopper directly today. We'll write about it when it has been tested end to end.

## Choosing your loop

There's no single right setup:

- **If you have a computational designer** and want full control, a Grasshopper canvas with Ladybug Tools gives you every setting.
- **If you want answers without becoming a simulation expert**, a hosted service that takes your normal model file is quicker to adopt.
- **Many teams use both**: a hosted service for quick comparisons across the whole office, and a detailed parametric study for the one façade that really matters.

Whatever you choose, measure the loop. Time how long it takes from "I changed the model" to "I can see the light". If the answer is more than a few minutes, that is the first thing to fix.
