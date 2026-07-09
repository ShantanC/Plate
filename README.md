# PLATE — NYC Dish Rankings

Rank the city by **dish, not restaurant**. Search one plate and get a
definitive, opinionated map of the best places that make *that one thing*,
#1 to #12. No feed. No login wall. No star-rating soup.

A native **SwiftUI iOS app**, built from the Claude Design handoff in
[`project/`](project/). The field-guide art direction — warm paper, near-black
ink, one electric rank-red — is reproduced faithfully from the mockup.

## Screens

| # | Screen | What it does |
|---|--------|--------------|
| 01 | **Search / Cover** | "What do you want to eat?" over a hairline list of featured indexes. The Spicy Rigatoni Index is live. |
| 02 | **Dish Map (hero)** | Dish headline, a desaturated street-grid map with 12 numbered rank pins, and the ranked list. Tap a pin to select it (the list scrolls to match); tap a row to open the spot. Pins drop in by rank. |
| 03 | **Spot Detail** | Rank badge, the critic's one-line verdict (Newsreader italic), a datasheet of the essentials, and Directions (opens Apple Maps). |
| 04 | **Share Card** | A poster-format top-5 index, presented as a sheet with a real image export (`ImageRenderer` → system share sheet). Reached via the share button on the Dish Map. |

## Design system

- **Color** — warm paper `#F3EDDF` / near-black ink `#17130F` / one electric
  rank-red `#EA2E1B`. The accent is earned: #1 gets it, everything else stays quiet.
- **Type** — Bricolage Grotesque (display) · JetBrains Mono (datasheet metadata)
  · Newsreader italic (the verdict lines). Bundled in [`PLATE/Resources/Fonts`](PLATE/Resources/Fonts).
- **Rank hierarchy** — #1 pin is large and red; 2–3 solid ink; 4+ quiet outline tokens.
- Tokens defined in [`PLATE/Theme/Theme.swift`](PLATE/Theme/Theme.swift).

## Project layout

```
PLATE.xcodeproj          Xcode project
PLATE/
  PLATEApp.swift         @main entry point
  Models/Spot.swift      Spot model + the 12 Spicy Rigatoni spots + featured list
  Theme/Theme.swift      Colors, fonts, tight-leading display headline helper
  Views/
    RootView.swift       NavigationStack + routes
    SearchView.swift     01 — Search / cover
    DishMapView.swift    02 — Dish Map hero (map + pins + ranked list)
    MapView.swift        The SVG street-grid base, drawn with Canvas
    RankTokens.swift     Rank pins + list/poster tokens (the visual hierarchy)
    SpotDetailView.swift 03 — Spot detail
    ShareCardView.swift  04 — Share card / poster + image export
  Resources/Fonts/       The three type families (9 weights)
  Assets.xcassets/       App icon, accent color, launch background
  Info.plist
project/                 The original Claude Design HTML/CSS/JS handoff bundle
```

## Build & run

Requirements: **Xcode 15+**, iOS **17.0+** deployment target.

```bash
open PLATE.xcodeproj
```

Select an iPhone simulator (or a device) and press **Run** (⌘R).

Before archiving for the App Store, set your own **Bundle Identifier** and
**Development Team** in *Signing & Capabilities* (the project ships with a
placeholder `com.plate.nyc` and automatic signing).

## Notes

- Content is seeded (the Spicy Rigatoni Index). The other featured indexes are
  present on the cover but not yet wired to data.
- The map is a stylized editorial base drawn in code — not a live map tile
  layer — matching the design's "map as a stage for the ranking" intent.
- The app is intentionally light-mode only (a warm-paper printed-guide feel).
