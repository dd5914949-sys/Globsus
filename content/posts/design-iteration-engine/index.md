---
title: "From measuring to improving: a design iteration engine for daylight"
slug: "design-iteration-engine"
seo_title: "Design Iteration for Daylight: Compare Options, Not Just Check Them"
description: "Most daylight studies check one finished design. A design iteration engine compares several options early and shows which change improves the light."
date: 2026-11-28T20:47:23-05:00
draft: false
rank: 1
author: "Phoebus Daylight"
categories: ["Design workflow"]
tags: ["design iteration", "design options", "sDA", "parametric design", "early design"]
keywords: ["daylight design iteration", "design option comparison", "daylight optimization", "design space exploration", "compare design alternatives daylight"]
cover: "cover.jpg"
cover_alt: "Four floor plans of the same long office block side by side, each coloured by daylight. Taller windows, a shallower plan and wider windows are bright across most of the floor; the version with light shelves is darker in the middle."
cover_caption: "Real Phoebus results · one 20 × 60 m floor, four versions with one change each · Level 1 · 21 March, 12:00, sunny sky · same scale, north up."
cover_brief: "1600×900. Four plan-view light maps of ONE floor in a 2×2 or 1×4 row: baseline, deeper reveals, lower sill, light shelf. Same lux scale for all, on navy #223042. Small label under each (A, B, C, D) and its sDA in pale gold #FCE7BE."
takeaways:
  - "Checking one design tells you if it passes. Comparing several tells you **what to change**."
  - "Start with 4 to 8 options and one clear goal, not thousands of runs."
  - "Change one thing at a time first, so you learn which move matters most."
  - "Keep a short record of each option and its score, so decisions survive the project."
sources:
  - title: "TU Delft: computational design exploration of large roof shading systems (daylight and thermal)"
    url: "https://repository.tudelft.nl/file/File_c7c08136-9112-48e3-af36-c2dbdf6b57e3"
  - title: "Politecnico di Milano: from manual optioneering to multi-objective façade optimization"
    url: "https://www.politesi.polimi.it/retrieve/f8fdb1bc-47e2-4799-89ba-ab9839fb5de1/A%20Parametric%20Framework%20for%20Adaptive%20Fa%c3%a7ade%20Design.pdf"
  - title: "Solemma: MEBKS TOYOSU atrium case study (Shimizu Corporation)"
    url: "https://www.solemma.com/blog/mebks-toyosu-atrium-case-study"
  - title: "Cardiff University: daylight design exploration with parametric processes and neural networks (Lorenz)"
    url: "https://orca.cardiff.ac.uk/id/eprint/142272/3/Final_Thesis_Lorenz.pdf"
  - title: "AUT: a daylight-driven design exploration framework"
    url: "https://www.aut.ac.nz/__data/assets/pdf_file/0003/1159023/P7.-Deependra-Poural.pdf"
---

Most daylight analysis happens like a driving test. A design is nearly finished, someone runs a simulation, and the answer comes back as pass or fail. If it fails, the team scrambles. If it passes, nobody learns much.

There is a better way to use the same tools. Instead of measuring one design, you **compare several on purpose** and let the differences tell you what to do next. We call that a design iteration engine. It is less a piece of software than a habit, and it works with any team size.

## Measuring is not the same as improving

A single result answers one question: *is this design good enough?* It cannot tell you whether a lower sill, a deeper reveal or a narrower floor plate would have done better, because you never tested them.

Researchers have been pointing this out for years. A thesis from Politecnico di Milano describes the shift from experience-based "optioneering" and trial and error toward systematically comparing façade alternatives with simulation. A TU Delft study of large roof shading systems tested three concept designs for daylight and heat, picked out the best features of each, and combined them into a stronger fourth concept before fine-tuning it.

That last step is the whole idea. **The best design was not one of the options you started with.** It came from seeing them side by side.

{{< img src="loop-diagram.png" alt="A circular diagram with four steps: set a goal, make options, run and compare, keep the winner and refine." caption="The iteration loop: goal, options, compare, refine. Then go round again with a narrower question." brief="Simple loop diagram, 1600×900, paper background #F6F2EA. Four steps on a circle joined by blue #2F6688 arrows: 1 Set one goal, 2 Make 4–8 options, 3 Run and compare on one scale, 4 Keep the best, refine. Fraunces labels, no icons or stock art." >}}

## The four parts of an iteration engine

### 1. One clear goal

Pick the number you are trying to move. For most early studies that is either:

- **Enough daylight:** the share of the floor that gets useful light most of the year (sDA, explained in [our plain guide to sDA, ASE and lux](/sda-ase-lux-explained/)), or
- **Light at a moment that matters:** lux on the desks at noon on 21 March, or on a winter afternoon.

Add one guard rail so you don't win the wrong game. If you push daylight up, watch direct sun and glare (ASE) at the same time. More light is not always better, a point we cover in a later article.

### 2. A small set of options that differ in one way

Start with **4 to 8 options**, not 400. Change one thing per option at first:

| Option | What changes | Why test it |
|---|---|---|
| A | Baseline, as drawn | Your reference point |
| B | Window head raised 300 mm | Light reaches deeper when it enters higher |
| C | Floor plate 2 m shallower | Less floor sits far from the glass |
| D | Exterior light shelf added | Shades the desks near the window, bounces light inward |
| E | Windows 30% wider, same spacing | More glass, but also more sun and heat to manage |

Changing one thing at a time is slower than changing everything at once, but you learn which move does the work. Once you know the two or three moves that matter, combine them.

### 3. Compare on one scale

Run every option with the **same sky, the same date and time, the same sensor grid and the same materials** except the thing you changed. Then put the results side by side on one colour scale. If option C uses a different scale from option A, your eye will lie to you.

{{< img src="options-table.png" alt="Four result cards side by side, one per design option, each with a light map and three figures. Wider windows score best with over 99% of the floor at 300 lux or more and a median of 609 lux; taller windows 97% and 570 lux; the shallower plan 96% and 516 lux; light shelves 82% and 437 lux." caption="Our own test: one floor of a 20 × 60 m block, four versions, each changing one thing. Figures are estimated from the map colours at a single moment (21 March, 12:00, sunny sky), not year-round scores." >}}

**What the test showed.** Wider windows and taller windows lifted almost the whole floor above 300 lux. The shallower plan did nearly as well with no extra glass at all. The light shelves did worst: at noon the sun is too high to strike the east and west façades, so the shelves had no direct sunlight to bounce inward, yet they still shaded part of the glass. They might do better on a south façade, or with a glare check, which this single-moment test does not measure. And the extra glass in the winning option brings more sun and heat to manage, a trade-off that only a year-round run shows. That is exactly why you compare rather than assume.

### 4. Keep a record and go round again

Write down each option, its numbers and the decision you made. One line each is enough. Six months later, when someone asks why the sills are at 900 mm, you have the answer, and the next project starts from what you learned.

Then go round the loop again with a narrower question: *taller and wider windows both help; which costs less glass and less glare for the same daylight?*

## How far can you take it?

Large firms push this very far. In a case study published by Solemma, Shimizu Corporation's digital design team ran about 400,000 design iterations for an office atrium in Tokyo. Without a top light the lobby floor averaged about 125 lux. A standard flat skylight raised that to about 247 lux. The atrium shape that came out of the iteration process reached about 531 lux, more than four times the first design.

You don't need 400,000 runs to get most of that value. The first handful of well-chosen options usually reveal the big moves: depth of plan, height of glazing, what sits outside the window. Large searches are for squeezing the last few percent out of a design that is already sound.

Speed is what makes iteration practical. Research at Cardiff University trained neural networks to stand in for full annual daylight simulations of a school atrium. The predicted sDA was within about 0.3 percentage points of the full simulation on average, and design-exploration time dropped by up to 71%. Fast feedback changes behaviour: when a run takes minutes rather than days, people actually try the extra option.

## A simple first study you can run this week

1. **Pick one typical floor** of a current project, early enough that the façade can still move.
2. **Choose the goal:** for a quick start, lux on the work plane at noon on 21 March under a clear sky.
3. **Make four versions** in Rhino or your BIM tool: baseline, higher window heads, shallower plan, light shelf.
4. **Run all four** with identical settings and export the light maps at the same scale.
5. **Put them on one page** with the numbers under each. Show it at the next design review.
6. **Note the winner and the runner-up**, then test a combination of the two.

{{< note title="Keep it honest" >}}
A single date and time shows *where* light falls. It does not tell you how a space performs over a year. Use it to compare options quickly, then confirm the finalists with a year-round run. Phoebus results are early-design estimates, not official certificates, and blinds and shades are not included yet.
{{< /note >}}

## Where Phoebus fits

We built Phoebus so this loop is quick enough to use in a normal week. You upload an IFC from Revit or Archicad, or a Rhino .3dm file, and see light levels on every floor in minutes, so testing option E costs you a coffee break, not a consultant's week. In our own checks against a strict reference calculation, single-moment results land within about 2%.

The habit matters more than the tool. Whatever you use, stop asking *does it pass?* and start asking *which option is better, and why?*
