# Images to make for the blog

Put each image in the post's own folder (`content/posts/<folder>/`) with exactly the file name shown. Until a file exists, the live site simply hides that image; `preview.bat` shows a dashed box with the brief instead.

## Rules for every image (from the Phoebus design system)

- **Real light maps are the brand's photography.** Plan views with walls in warm white, windows in gold, light painted on the lux scale (30 lux dark brown → 5,000+ warm white). Never stock photos of buildings, people or suns.
- **Every light map gets a caption**: building, floor, date, time and sky. Example: *Real Phoebus result · office near Boston · ground floor · 21 March, 12:00, sunny day*.
- **Diagrams** use only the brand colours: charcoal `#656970` / `#51565F`, paper `#F6F2EA`, gold `#E9B35C` (on charcoal) or `#8C5A14` (on paper), Fraunces for titles, Inter for labels.
- **Don't copy images from the cited case studies** (NYT, Shimizu, Lake|Flato, etc.). Draw your own diagrams or use your own Phoebus runs.
- **Numbers in images must be real.** If you don't have the real figure, leave the number off.
- **No AI-generated 'photos' of real buildings or people.** AI tools are fine for abstract backgrounds or to help lay out diagrams; light maps should come from real runs.

## Sizes and files (for speed and SEO)

| Use | Size | Format | Target weight |
|---|---|---|---|
| `cover.jpg` (top of article, cards and social shares) | 1600×900 (16:9). Keep important content in the centre 1200×630 area; social sites crop to that | JPG (quality ~82) | under 300 KB |
| Inline light maps and diagrams | 1600 px wide | PNG for diagrams with flat colour and text; JPG for light maps | under 250 KB |

Hugo converts everything to WebP automatically on the live site, and makes the 1200×630 social image from the cover. Write the `alt` text in each post as a plain description of what the image shows; it's already drafted for you.

## Priority order

1. **Covers for posts 1–5** (5 images). Without them the cards show the brand pattern, which is fine, but covers lift click-through on social and search.
2. **Light maps from your own runs**: the Boston office (sDA/ASE pair for post 3), and a 4-option comparison of one floor (post 1).
3. **Diagrams** (loops, timelines, scales). Quick to make in Figma, Illustrator or even PowerPoint using the colours above.

---

## 1. From measuring to improving: a design iteration engine for daylight
Folder: `content/posts/design-iteration-engine/`

| File | What to make | Alt text (already in the post) |
|---|---|---|
| `cover.jpg` | 1600×900. Four plan-view light maps of ONE floor in a 2×2 or 1×4 row: baseline, deeper reveals, lower sill, light shelf. Same lux scale for all, on charcoal #51565F. Small label under each (A, B, C, D) and its sDA in gold #F2C879. | Four floor plans of the same office side by side, each painted with a warm daylight map. The last plan is brightest and most even. |
| `loop-diagram.png` | Simple loop diagram, 1600×900, paper background #F6F2EA. Four steps on a circle joined by gold #8C5A14 arrows: 1 Set one goal, 2 Make 4–8 options, 3 Run and compare on one scale, 4 Keep the best, refine. Fraunces labels, no icons or stock art. | A circular diagram with four steps: set a goal, make options, run and compare, keep the winner and refine. |
| `options-table.png` | Results table, 1600×1000. Five rows (A–E). Columns: thumbnail light map (same lux scale), sDA %, ASE %, one-line note. Highlight the best row with a gold-tint band. Paper #FFFFFF card, hairline #E4DDD0 rules, Inter text. Use your real run numbers only. | A table of five design options with their daylight score, sun-exposure score and a small light map for each. |

## 2. Why daylight analysis belongs at the start of design, not the end
Folder: `content/posts/daylight-analysis-early-design-stage/`

| File | What to make | Alt text (already in the post) |
|---|---|---|
| `cover.jpg` | 1600×900. Three massing studies (e.g. deep block, courtyard, L-shape) as plan-view light maps of the same floor area, same lux scale, on charcoal #51565F. Labels in Inter, key sDA or average lux under each in gold #F2C879. | Three simple building massing models seen from above, each with a daylight map on its floor plates. |
| `decision-timeline.png` | Horizontal timeline graphic, 1600×700, paper #F6F2EA. Stages: Concept, Schematic, Design development, Construction docs, Construction. Above each, the daylight decisions still open (big gold-on-paper #8C5A14 words early, small grey words late). No stock icons. | A timeline from concept to construction. Early stages are labelled with the daylight decisions made there: orientation, depth, height, glazing. Late stages show only small fixes: blinds, finishes. |
| `massing-comparison.png` | Side-by-side pair, 1600×800, on charcoal #51565F: deep rectangular plate vs same area with a courtyard. Real Phoebus light maps on the lux scale (dark brown → amber → warm white), with a small legend from 30 to 5,000 lux. Caption line with date/time/sky. | Two floor plans of the same office. The deep plan on the left has a dark core; the plan with a central courtyard on the right is evenly lit. |

## 3. sDA, ASE and lux explained without the jargon
Folder: `content/posts/sda-ase-lux-explained/`

| File | What to make | Alt text (already in the post) |
|---|---|---|
| `cover.jpg` | 1600×900. One clean plan-view light map on charcoal #51565F with the full Phoebus lux legend (30, 100, 300, 1,000, 2,500, 5,000+). Walls warm white, windows gold. Caption: building, floor, date, time, sky. | A floor plan painted in daylight colours from dark brown to warm white, with a legend from 30 to 5,000 lux. |
| `lux-scale.png` | Horizontal legend graphic, 1600×500, paper #F6F2EA. Six colour steps using the brand lux tokens: 30 #16120E, 100 #3A2212, 300 #844614, 1,000 #D4822A, 2,500 #F3C66B, 5,000+ #FFF6DE. Under each, an everyday example (corridor, desk work, bright office, near a window, sun patch). Log spacing. | A colour scale running from dark brown at 30 lux through amber at 300 and 1,000 lux to warm white at 5,000 lux and above, with everyday examples under each step. |
| `sda-vs-ase.png` | Pair of plan maps, 1600×800, charcoal #51565F. Left: sDA pass/fail map (daylit points in gold #E9B35C, not daylit in charcoal deep). Right: ASE map (over-exposed points in warm white #FFF6DE). Same floor. Labels sDA 77.9% and ASE 29.3% in gold #F2C879 only if this is the real Boston run. | Two floor plans side by side. Left: sDA map showing most of the floor green as daylit. Right: ASE map of the same floor showing a band of strong direct sun near the south windows. |

## 4. The computational feedback loop: connecting daylight analysis to Rhino, Grasshopper and APIs
Folder: `content/posts/computational-design-feedback-loop/`

| File | What to make | Alt text (already in the post) |
|---|---|---|
| `cover.jpg` | 1600×900. Screenshot-style composite: Rhino viewport (dark UI) with a floor coloured on the Phoebus lux scale, and beside it a small panel of 2–3 sliders (window head height, plan depth, shade depth). Use your own screenshot; crop out unrelated UI. No third-party logos. | A Rhino viewport showing a building model whose floor plates are coloured with a daylight map, next to a simple parametric slider panel. |
| `five-links.png` | Loop diagram, 1600×800, paper #F6F2EA. Five steps around a circle with gold-on-paper #8C5A14 arrows: Model → Translate → Simulate → Return → Decide. Under each, one short line (e.g. 'Rhino / BIM', 'surfaces, glass, grid, north', 'sky + sun', 'colours on the model', 'change one thing'). Fraunces headings, Inter text. | A loop diagram with five labelled steps: model, translate, simulate, return, decide. |
| `api-diagram.png` | Simple diagram, 1600×700, paper #F6F2EA: left a laptop with a building outline, arrow 'model (IFC / .3dm)' to a rounded box 'remote simulation', arrow back 'light map + scores'. Brand charcoal and gold only, no cloud clip-art or vendor logos. | A diagram showing a laptop with Rhino sending a model to a cloud service and receiving a coloured daylight map back. |

## 5. From simulation to design decision: five published cases where daylight analysis changed the building
Folder: `content/posts/simulation-to-design-decision/`

| File | What to make | Alt text (already in the post) |
|---|---|---|
| `cover.jpg` | 1600×900. Generic before/after pair on charcoal #51565F: the same classroom plan, 'As designed' vs 'After change' (e.g. light shelf + shade). Your own Phoebus light maps only; do NOT reproduce images from the cited projects. Label clearly as illustrative. | A before-and-after pair of classroom floor plans with daylight maps. After adding a light shelf, light is more even across the room. |
| `case-nyt-diagram.png` | Our own simple section diagram, 1600×700, paper #F6F2EA: façade with roller shade, ceiling lights, an arrow showing a ~7 m 'daylight dimming zone', a photosensor icon. Brand colours only. Do not use photos of the Times building. | A section diagram of an office floor showing a window, an automated shade, and a 7-metre daylight zone where electric lights dim. |

## 6. Daylight vs. glare: why more light isn't always better  *(outline: images later)*
Folder: `content/posts/daylight-vs-glare/`

| File | What to make | Alt text (already in the post) |
|---|---|---|
| `cover.jpg` | same office, ASE map showing a sun band by the south glass | — |

Planned inline images:
- cover.jpg: same office, ASE map showing a sun band by the south glass
- glare-sequence.png: three moments (9:00, 12:00, 16:00) showing a sun patch moving across desks
- fix-comparison.png: before/after adding an exterior shade, sDA and ASE under each

## 7. Beyond daylight: solar exposure, shading, heat and energy in one picture  *(outline: images later)*
Folder: `content/posts/environmental-intelligence-daylight-solar-thermal/`

| File | What to make | Alt text (already in the post) |
|---|---|---|
| `cover.jpg` | façade solar-exposure map beside a floor daylight map | — |

Planned inline images:
- cover.jpg: façade solar-exposure map beside a floor daylight map
- tradeoff-chart.png: window-to-wall ratio vs sDA and vs cooling load (your own data only)
- scorecard.png: a one-page option scorecard (daylight, sun, view)

## 8. AI and the future of building performance simulation  *(outline: images later)*
Folder: `content/posts/ai-building-performance-simulation/`

| File | What to make | Alt text (already in the post) |
|---|---|---|
| `cover.jpg` | abstract diagram of model → AI assistant → simulation → result (brand colours, no robot imagery) | — |

Planned inline images:
- cover.jpg: abstract diagram of model → AI assistant → simulation → result (brand colours, no robot imagery)
- surrogate-vs-sim.png: scatter of predicted vs simulated values (only with real data)

## 9. Daylight simulation vs. real-world conditions: accuracy, assumptions and limits  *(outline: images later)*
Folder: `content/posts/daylight-simulation-vs-real-world/`

| File | What to make | Alt text (already in the post) |
|---|---|---|
| `cover.jpg` | a light meter on a desk beside the matching simulated plan (your own photo) | — |

Planned inline images:
- cover.jpg: a light meter on a desk beside the matching simulated plan (your own photo)
- validation-chart.png: simulated vs reference ratio for three skies (from your validation data)

## 10. The role of daylight in sustainable architecture  *(outline: images later)*
Folder: `content/posts/daylight-sustainable-architecture/`

| File | What to make | Alt text (already in the post) |
|---|---|---|
| `cover.jpg` | section diagram of passive daylight strategies (our own drawing) | — |

Planned inline images:
- cover.jpg: section diagram of passive daylight strategies (our own drawing)
- rating-systems.png: simple table graphic LEED vs EN 17037

## 11. Daylight analysis for architects who don't specialise in building performance  *(outline: images later)*
Folder: `content/posts/daylight-analysis-for-non-specialists/`

| File | What to make | Alt text (already in the post) |
|---|---|---|
| `cover.jpg` | a simple box-room light map with annotations | — |

Planned inline images:
- cover.jpg: a simple box-room light map with annotations
- checklist.png: one-page printable checklist (brand style)

## 12. Daylight across building types: schools, offices, homes, healthcare  *(outline: images later)*
Folder: `content/posts/daylight-building-typologies/`

| File | What to make | Alt text (already in the post) |
|---|---|---|
| `cover.jpg` | 2×2 grid of four typology plans with light maps | — |

Planned inline images:
- cover.jpg: 2×2 grid of four typology plans with light maps
- typology-table.png: metric by typology summary

## 13. The cost of not doing daylight analysis  *(outline: images later)*
Folder: `content/posts/cost-of-skipping-daylight-analysis/`

| File | What to make | Alt text (already in the post) |
|---|---|---|
| `cover.jpg` | a deep-plan light map with a dark core highlighted | — |

Planned inline images:
- cover.jpg: a deep-plan light map with a dark core highlighted
- rule-vs-sim.png: same WWR, two very different light maps

## 14. Daylight and human experience: comfort, views and circadian rhythm  *(outline: images later)*
Folder: `content/posts/daylight-human-experience/`

| File | What to make | Alt text (already in the post) |
|---|---|---|
| `cover.jpg` | own photo of a daylit workspace with a view (no stock) | — |

Planned inline images:
- cover.jpg: own photo of a daylit workspace with a view (no stock)
- views-diagram.png: section showing view lines from desks

## 15. Daylight design around the world: climate, latitude and seasons  *(outline: images later)*
Folder: `content/posts/daylight-design-around-the-world/`

| File | What to make | Alt text (already in the post) |
|---|---|---|
| `cover.jpg` | same room, three cities, same date/time, three light maps | — |

Planned inline images:
- cover.jpg: same room, three cities, same date/time, three light maps
- sunpath.png: simple sun-path comparison for three latitudes
