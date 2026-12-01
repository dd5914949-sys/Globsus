---
title: "sDA, ASE and lux explained without the jargon"
slug: "sda-ase-lux-explained"
seo_title: "sDA, ASE and Lux Explained: A Plain Guide to Daylight Metrics"
description: "What lux, spatial daylight autonomy (sDA) and annual sunlight exposure (ASE) mean, how they are calculated, and how to read them on a real project."
date: 2026-11-28T20:47:30-05:00
draft: false
rank: 3
author: "Phoebus Daylight"
categories: ["Daylight basics"]
tags: ["sDA", "ASE", "lux", "LEED", "LM-83", "EN 17037", "daylight metrics"]
keywords: ["sDA ASE explained", "spatial daylight autonomy", "annual sunlight exposure", "what is lux", "sDA 300/50", "ASE 1000 250", "LEED daylight credit"]
cover: "cover.jpg"
cover_alt: "Floor plan of an office level coloured from dark brown to warm cream. The open areas along the windows are cream, meaning they get 300 lux or more for most of the year; small rooms in the middle are dark brown."
cover_caption: "Real Phoebus result · office test model · Level 1 · whole year (sDA): the share of working hours each spot gets 300 lux or more from daylight."
cover_brief: "1600×900. One clean plan-view light map on charcoal #51565F with the full Phoebus lux legend (30, 100, 300, 1,000, 2,500, 5,000+). Walls warm white, windows gold. Caption: building, floor, date, time, sky."
takeaways:
  - "**Lux** is how much light lands on a surface right now. About 300 lux is comfortable for desk work."
  - "**sDA** is the share of the floor that gets at least 300 lux for at least half the working hours of the year."
  - "**ASE** is the share of the floor that gets strong direct sun (over 1,000 lux) for more than 250 working hours a year. Lower is better."
  - "Read them together: high sDA with high ASE usually means plenty of light but a glare and overheating problem."
sources:
  - title: "ANSI/IES LM-83-23: Approved method for sDA and ASE"
    url: "https://webstore.ansi.org/standards/iesna/ansiieslm8323"
  - title: "IES LM-83 scope and background (GlobalSpec summary)"
    url: "https://standards.globalspec.com/std/14594724/lm-83"
  - title: "Architect magazine: annual daylighting performance metrics, explained"
    url: "https://www.architectmagazine.com/?p=333721"
  - title: "LEEDuser: LEED v4.1 daylight credit (BD+C)"
    url: "https://leeduser.buildinggreen.com/taxonomy/term/5140"
  - title: "LEEDuser: LEED v4.1 daylight credit (Commercial Interiors)"
    url: "https://leeduser.buildinggreen.com/credit/CI-v4.1/EQc7"
  - title: "NIH technical bulletin: daylighting and the European standard EN 17037"
    url: "https://orf.od.nih.gov/TechnicalResources/Documents/Technical%20Bulletins/19TB/Daylighting%20%e2%80%93%20European%20Standard%20EN%2017037%20October%202019-Technical%20Bulletin_508.pdf"
  - title: "VELUX: using EN 17037 to achieve good daylighting"
    url: "https://designingwithdaylight.velux.com/en/15-using-en-17037"
---

Daylight reports are full of abbreviations. sDA, ASE, DA, UDI, DF, "300/50", "1000,250". If you are not a lighting specialist, it can feel like the report was written for someone else.

It doesn't need to. Three ideas cover almost everything you'll see in practice: **lux**, **sDA** and **ASE**. This guide explains each one in plain words, shows how they are worked out, and then reads a real result.

## Lux: how much light, right now

**Lux** measures how much light falls on a surface at a given moment. One lux is very little. To give you a feel for the scale:

| Situation | Roughly |
|---|---|
| A dim corridor | 50–100 lux |
| Comfortable desk work | about 300 lux |
| A well-lit office | 300–500 lux |
| Outdoors under an overcast sky | around 10,000 lux |
| Outdoors in direct summer sun | up to about 100,000 lux |

Inside a building, daylight levels change all the time: with the hour, the season, the weather and the blinds. So a lux value always comes with a **when**: *450 lux on the desks at noon on 21 March under a clear sky.*

That makes single-moment lux studies excellent for seeing *where* light falls and comparing options. It also means one moment can't tell you how a space performs over a year. For that you need the next two metrics.

{{< img src="lux-scale.png" alt="A colour scale running from dark brown at 30 lux through amber at 300 and 1,000 lux to warm white at 5,000 lux and above, with everyday examples under each step." caption="The light scale used on Phoebus maps. 300 lux, the comfortable desk-work level, is the amber middle." brief="Horizontal legend graphic, 1600×500, paper #F6F2EA. Six colour steps using the brand lux tokens: 30 #16120E, 100 #3A2212, 300 #844614, 1,000 #D4822A, 2,500 #F3C66B, 5,000+ #FFF6DE. Under each, an everyday example (corridor, desk work, bright office, near a window, sun patch). Log spacing." >}}

## sDA: is there enough daylight, most of the time?

**Spatial daylight autonomy (sDA)** answers a simple question: *what share of this floor gets enough daylight for most of the working year?*

It is defined in a method published by the Illuminating Engineering Society, called LM-83 (the current edition is LM-83-23). The usual version is written **sDA300/50%**, which reads as:

> The percentage of the floor area that gets at least **300 lux** from daylight for at least **50%** of the occupied hours in a year.

How it is worked out, in plain steps:

1. Lay a grid of measuring points over the floor at desk height.
2. Use a year of real hourly weather for the site.
3. For every point and every working hour (8 am to 6 pm, all year), calculate the daylight.
4. Mark a point as "daylit" if it reaches 300 lux for at least half of those hours.
5. sDA is the share of points that are marked daylit.

So **sDA 60%** means 60% of the floor gets useful daylight most of the year, and 40% mostly relies on electric light.

### What counts as good?

The LM-83 research found that occupants generally **preferred** spaces with sDA of 75% or more and **accepted** spaces between 55% and 74%, as Architect magazine summarises. LEED v4.1 uses sDA for its daylight credit. For most building types, the simulation route gives points when the average sDA across regularly occupied areas reaches:

| Average sDA300/50% | LEED v4.1 points (most building types) |
|---|---|
| 40% or more | 1 |
| 55% or more | 2 |
| 75% or more | 3 |

Always check the current rating-system text for your project type before relying on a threshold. Healthcare and some other types use different tables.

## ASE: how much harsh, direct sun?

More daylight is not always better. Direct sun on a desk causes glare and heat. **Annual sunlight exposure (ASE)** measures that side of the story.

It is usually written **ASE1000,250h**:

> The percentage of the floor area that gets more than **1,000 lux of direct sunlight** for more than **250 occupied hours** a year.

ASE is calculated with no blinds drawn, because its job is to show where sun will strike if nothing stops it. **Lower is better.** LEED v4.1 asks that any regularly occupied space with ASE above 10% explains how glare will be handled.

### Why sDA and ASE come as a pair

The two metrics pull in opposite directions. Big glass walls raise sDA, but they also raise ASE. A design that only chases sDA can end up with a bright floor that people cover with blinds all day, which defeats the point. Reading both together tells you whether you have **useful** daylight or just **a lot of** daylight.

{{< compare left="sda.png" right="ase.png" left_label="sDA" right_label="ASE" left_key="#D4922E=Enough daylight (300 lux for half the year or more);#5B606A=Not enough" right_key="#D4922E=Within the limit;#FFF1CF=Too much direct sun (over 1,000 lux for more than 250 hours)" left_alt="sDA map of Level 1: almost every tile is gold, meaning it gets enough daylight, except a cluster of grey tiles in the small rooms in the middle of the plan." right_alt="ASE map of the same floor: the left half of the plan is pale cream, meaning it gets too much direct sun; the middle and right are gold, within the limit." caption="Drag the slider. Same floor, same tiles, two questions: where is there enough daylight most of the year (sDA), and where does strong sun land too often (ASE)? Real Phoebus result · office test model · Level 1 · 1,101 points on a 0.35 m grid · north is up." >}}

## Reading a real result

Here is a real year-round Phoebus test run on an office model near Boston, using the high-quality setting and a measuring point every half metre:

- **sDA300/50%: 77.9%**
- **ASE1000,250h: 29.3%**

What does that tell an architect?

1. **There is plenty of daylight.** At 77.9%, the floor is above the 75% "preferred" level, and above the top LEED threshold for average sDA.
2. **There is also far too much direct sun.** ASE of 29.3% is nearly three times the 10% line. Almost a third of the floor gets strong sun on more than 250 working hours a year.
3. **So the real sDA will be lower.** In practice people will close blinds on those sunny zones. Phoebus does not model blinds yet, so its sDA is an upper bound. Once shading is added, some of that 77.9% will drop.
4. **The design move is shading, not more glass.** Exterior shading, deeper reveals or a different glazing layout on the sunny façades would lower ASE while keeping much of the daylight.

That is the value of reading both numbers. Either one alone would have told a misleading story.

## Other metrics you may see

- **Daylight factor (DF):** the ratio of indoor to outdoor light under a standard overcast sky, as a percentage. It is simple and ignores climate and orientation, which is why year-round metrics were developed. It's still used, including as one route in the European standard.
- **EN 17037 (Europe):** asks that a target of 300 lux is reached over 50% of a space for at least half the daylight hours of the year, with further targets for the rest of the space. It is close in spirit to sDA, but not identical, so don't swap the numbers between the two.
- **Daylight autonomy (DA):** the share of working hours a single point meets a target. sDA is built from DA values across the floor.
- **Useful daylight illuminance (UDI):** the share of hours light falls in a comfortable band, neither too dark nor too bright.

## Two cautions

**These metrics describe the building, not the people.** LM-83 itself says sDA and ASE describe an "asset" value under standard assumptions, not a prediction of what real occupants will experience with real weather and real blinds.

**They were developed in a particular context.** The foundational LM-83 research studied offices, classrooms and similar spaces in the continental United States, around 35 to 55 degrees latitude. Apply them carefully to very different climates, latitudes or building types.

{{< note title="Phoebus limits, in plain words" >}}
Phoebus results are early-design estimates, not official certificates. Blinds and shades are not included yet, so sDA is an upper bound wherever shading will be needed. Year-round (sDA and ASE) runs need an account and a weather file for the site.
{{< /note >}}

## A cheat sheet

- **Lux:** light on a surface at one moment. ~300 lux suits desk work.
- **sDA300/50%:** share of floor with ≥300 lux for ≥50% of working hours. Higher is better; 55% is acceptable, 75% is preferred.
- **ASE1000,250h:** share of floor with >1,000 lux of direct sun for >250 working hours. Lower is better; above 10% needs a glare plan.
- **Read sDA and ASE together.** High sDA plus high ASE usually means: add shading, not glass.
