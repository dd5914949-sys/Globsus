# Competing content and keyword landscape (researched 28 Nov 2026)

Who already writes about our topics, what they cover, and the gap each Phoebus article aims at. Not published on the blog (Hugo only builds `content/`).

## Who ranks for these themes

| Source | Type | What they cover | How we differ |
|---|---|---|---|
| Autodesk Forma blog and solution pages | Software vendor | Early-stage "daylight potential" on façades, daylighting in architecture overview | Vendor-led. We stay tool-neutral and explain metrics in plain words |
| cove.tool blog ("what is daylight and glare analysis") | Software vendor | sDA, ASE, LEED and early-stage modelling | Similar topics; we go deeper on reading results together and on limits |
| Solemma / ClimateStudio blog | Software vendor | Strong project case studies (Lake\|Flato, Shimizu MEBKS TOYOSU, high latitudes) | Great source material for our case-study post; we summarise across vendors |
| LightStanza blog | Software vendor | Consultant case studies in schools (Verdacity) | Used in post 5 |
| Ladybug Tools, Novatr, TU Delft Digipedia, Udemy | Open-source / education | Grasshopper + Honeybee tutorials and workflows | Tutorial-heavy; our post 4 explains the loop and its failure points for non-coders |
| Architect magazine | Trade press | "Annual daylighting performance metrics, explained" (LM-83) | Authoritative but technical; post 3 is the plain-language version with a worked real example |
| LEEDuser / BuildingGreen | Certification guidance | LEED v4.1 daylight credit thresholds and documentation | We reference thresholds, link out for compliance detail |
| VELUX, Kingspan Light + Air, Kalwall | Manufacturers | EN 17037, daylight design guides, daylight modelling services | Product-led; useful for EN 17037 and typology posts |
| University theses (TU Delft, Chalmers, PoliMi, Cardiff, PSU) | Research | Design exploration, early-stage integration, ANN surrogates | Rich evidence; we translate findings into practice |

## Target search phrases by post

| # | Post | Main phrases |
|---|---|---|
| 1 | Design iteration engine | daylight design iteration, compare design alternatives daylight, design space exploration, daylight optimization |
| 2 | Early design stage | daylight analysis early design stage, early stage daylight modeling, massing daylight study |
| 3 | sDA, ASE, lux | sDA ASE explained, spatial daylight autonomy, annual sunlight exposure, sDA 300/50, LEED daylight credit, what is lux |
| 4 | Feedback loop | Grasshopper daylight workflow, daylight analysis Rhino, parametric daylight analysis, cloud daylight simulation API |
| 5 | Case studies | daylight analysis case study, daylight simulation case study, daylighting design examples |
| 6–15 | See each outline's "Target search phrases" | |

## Content gaps we can own

1. **Plain-language reading of real results** (sDA and ASE together, with a real run). Most competitors define metrics but rarely interpret a result.
2. **Honest limits.** Few vendor blogs say what their tool doesn't do. Our brand voice makes this a strength.
3. **Cross-vendor case-study round-ups.** Vendor blogs only feature their own customers.
4. **Workflow for non-specialists** (post 11), between beginner tutorials and engineer-level guidance.

## Facts checked for the first five posts

- LM-83 sDA300/50% and ASE1000,250h definitions; current edition LM-83-23; research basis 35–55° latitude, US spaces; "asset value" caveat.
- LEED v4.1 option 1: average sDA 40 / 55 / 75% → 1 / 2 / 3 points for most types; ASE over 10% needs a glare explanation (LEEDuser).
- Occupant preference: sDA ≥75% preferred, 55–74% nominally accepted (Architect magazine).
- EN 17037: 300 lux over 50% of the space for half the daylight hours (NIH bulletin).
- NYT HQ (LBNL): ~401 m² mock-up, 9 months; 20–23% and 52–59% lighting savings in the 7 m zone; building ~24% below comparable NYC buildings (Scientific American).
- Shimizu MEBKS TOYOSU: ~125 → 247 → 531 lux, ~400,000 iterations (Solemma).
- Cardiff (Lorenz): ANN sDA error ~0.3 points; up to 71% less time.
- Tan, Otto & Wood 2017: early decision changes ~5× the cost impact of late ones.
- Phoebus internal validation (Nov 2026): single-moment results 0.98–1.00 of strict reference; Boston trial model sDA 77.9%, ASE 29.3%, blinds not modelled.

## Things to watch

- **LEED v5** has been released alongside v4.1. Before publishing post 3, check whether you want to add v5 daylight thresholds.
- **Heschong school studies** (outline 14) are widely quoted and later debated. Present both sides.
- **Grasshopper:** the brand rules say not to claim Grasshopper support until it's tested end to end. Post 4 discusses Grasshopper as an industry workflow and states that Phoebus doesn't connect to it directly yet. Update that paragraph when the connection ships.
