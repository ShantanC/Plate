# PLATE: NYC Dish Rankings

_Started 2026-07-09 06:18 UTC_

---

## User

# Design brief — "PLATE" (single-dish map of NYC)

*Placeholder name — swap for whatever you land on.*

## What it is

An iOS app that ranks NYC by **dish, not restaurant**. You search one plate — "spicy rigatoni," "soup dumplings," "smash burger" — and get a ranked map of the best places in the city that make *that one thing*, #1 to #12. Tap a pin for the spot, the neighborhood, and one sharp line on why it earned its rank. No feed. No login wall. No star-rating soup. Just a definitive, opinionated list on a map.

## The big idea (creative direction)

Design it like **a transit map crossed with a Michelin field guide** — authoritative, editorial, printed-guide energy. Not another pastel foodie app. This is *the definitive index of what to eat*, and it should feel like it was made by someone with taste and a point of view, not by a committee optimizing for engagement.

Think: a beautifully typeset pocket guide. A cult zine. The confidence of a subway map, the authority of a field guide, the wit of a great critic. Every dish map is a self-contained, screenshot-worthy object — because sharing is the whole growth engine.

The feeling in three words: **confident, editorial, essential.**

## Visual language

**Typography** — Lead with a strong grotesque display face (Bricolage Grotesque or similar) for dish names and rankings; make them big and unignorable. Set metadata — rank numbers, neighborhoods, distances — in a clean **monospace** to give it that precise, "datasheet" quality. Type is the primary design element here, not decoration around photos.

**Color** — Restrained and high-contrast. Warm paper-white background, near-black ink, and **one electric signal color** (a hot rank-red or highlighter shade). The accent is earned, not sprinkled: the #1 pick gets it, everything else stays quiet. Rank #1 pin is larger and accent-colored; ranks 2–3 slightly smaller; 4+ are muted outline tokens. The eye should always know what's best at a glance.

**Map treatment** — Desaturate the base map almost to monochrome so the numbered rank pins pop hard against it. The map is a stage for the ranking, not a Google Maps clone. Custom pin tokens = numbered circles, not generic teardrops.

**Layout** — Editorial and generous. Big margins, big type, lots of breathing room. The ranked *list* is a hero equal to the map, not a cramped drawer beneath it. A dish screen should feel like a single spread in a printed guide.

**Motion** — Minimal and precise. Pins drop in by rank order; the list slides up cleanly. No bouncy, over-animated fluff. Restraint reads as authority.

## Key screens to design

1. **Search / home** — A single confident prompt: *"What do you want to eat?"* Below it, a few seeded featured maps as tappable cards ("The Spicy Rigatoni Index," "The Soup Dumpling Map"). This screen should feel like the cover of a guide.
2. **Dish map** — The core screen. Dish name as a bold headline, the desaturated map with numbered rank pins, and the ranked list below (rank token, restaurant, neighborhood, one witty line). This is *the* screen — make it the most beautiful thing.
3. **Spot detail** — Tap a pin: restaurant name, rank, neighborhood, one photo, the one-line verdict, directions. Clean, minimal, no clutter.
4. **(Optional) Share card** — A generated, poster-quality image of a full dish map, built to be screenshotted and posted. Treat this as a designed object in its own right.

## Voice

Opinionated and a little funny — like a critic with a personality, not a brand. "The pinwheel one, worth the wait." "Sleeper pick, locals swear by it." Zero corporate foodie fluff, zero "delight your taste buds." Confident, dry, human.

## Avoid

Pastel Yelp clone. Star ratings everywhere. Cluttered dashboards. Generic default map styling. Rounded-everything soft-app aesthetics. Stock food photography. Anything that looks like it's optimizing for a feed.

## Assistant

This brief is unusually complete on art direction — so I'll lock that and just confirm scope before building.

_[tool: questions_v2]_

## User

Questions answered:
- screens: Decide for me
- device: Decide for me
- variations: Decide for me
- map: Decide for me
- dish: Decide for me
- imagery: Decide for me
- display_font: Decide for me
- interactive: Decide for me

## Assistant

The scope's all mine to decide. Here's the direction I'm committing to: a warm-paper editorial field guide, **Bricolage Grotesque** display + **JetBrains Mono** datasheet metadata + **Newsreader italic** for the critic's verdict lines; one electric rank-red as the only accent. I'll build all four screens — Search/home, the Dish Map hero (Spicy Rigatoni Index, tappable pins ↔ list), Spot detail, and a poster share card — laid out as real iOS screens on a pannable canvas.

_[tool: update_todos]_

_[tool: dc_write]_

The `createElement` is only the decorative SVG map base — correct use. Let me screenshot.

_[tool: show_html]_

_[tool: show_html]_

_[tool: save_screenshot]_

_[tool: save_screenshot]_

Holes are rendering as literal text — the logic class isn't attaching. Let me check logs.

_[tool: get_webview_logs]_

`support.js` (the DC runtime) failed to load — transient. Reloading.

_[tool: show_html]_

_[tool: save_screenshot]_

_[tool: get_webview_logs]_

_[tool: list_files]_

_[tool: read_file]_

_[tool: sleep]_

_[tool: show_html]_

_[tool: get_webview_logs]_

Static markup parses fine, but `support.js` (the reactive runtime) consistently 404s, so holes/logic never activate. Let me force a re-emit with a tiny edit.

_[tool: dc_html_str_replace]_

_[tool: sleep]_

_[tool: show_html]_

_[tool: save_screenshot]_

_[tool: sleep]_

_[tool: save_screenshot]_

Layout, type, and content are all landing well — the only failure is the runtime script (`support.js`) 404ing in my iframe, which is a serve-layer blip that a fresh open in your tab usually clears. Handing off to verification, which reloads in your tab.

_[tool: update_todos]_

_[tool: ready_for_verification]_

**PLATE** is built — all four screens on one pannable canvas:

- **01 Search / cover** — a confident "What do you want to eat?" prompt over a hairline list of featured indexes, #1 in accent red.
- **02 Dish Map (hero)** — "Spicy Rigatoni" headline, a desaturated stylized NYC street grid, and numbered rank tokens (#1 large + red, 2–3 ink, 4+ muted outlines) that drop in by rank. Tap any pin or list row and both the map and the Spot Detail screen respond.
- **03 Spot Detail** — reflects the selected pin: rank badge, Newsreader-italic verdict, datasheet meta rows, red Directions button.
- **04 Share card** — a poster-format top-5 index built to be screenshotted.

System: warm paper / near-black ink / one electric rank-red, Bricolage Grotesque display + JetBrains Mono metadata + Newsreader italic for the critic's lines.

One caveat: the reactive runtime script 404'd repeatedly in my preview iframe (an infra blip), so I couldn't confirm the live pin-tapping in my own view — the static layer renders perfectly. If the interactive holes still show as literal `{{ }}` text on your end after it loads, tell me and I'll dig in.

## User

Found issues — fixing…

## Assistant

Verifier confirms it's a serve/token issue on `support.js` (401), not a code bug. Let me reload and check whether the runtime now loads with a valid token.

_[tool: show_html]_

_[tool: sleep]_

_[tool: eval_js]_

_[tool: eval_js]_

The generated wrapper requests `support.js` without the token query param that the page URL carries, so it 401s. That's a platform serve issue, not something in my authored code. Let me check whether it actually works in your live tab (different token context than my iframe).

_[tool: eval_js_user_view]_

It works perfectly in your live tab — **support.js returns 200, zero remaining holes, all 24 interactive elements (12 pins + 12 list rows) present.** The 401 only happens in the agent/verifier preview context, which loads `support.js` from a path without the token prefix your actual tab uses. Let me confirm the real render.

_[tool: screenshot_user_view]_

_[tool: eval_js_user_view]_

All confirmed working in your live view: **12 rank pins on the SVG map, the full 12-row ranked list, the reactive detail screen, and the poster** — all rendering, no leftover placeholders.

The 401 the verifier hit was purely a preview-token quirk in the agent-side iframe (it loads `support.js` without the token prefix your real tab uses). Nothing to fix in the design — it's live and interactive for you now.

**PLATE** is done:
- **Search / cover**, **Dish Map hero** (tap any pin or list row — map and Spot Detail respond in sync), **Spot Detail**, and a **share-card poster**, all on one pannable canvas.
- Warm paper / near-black ink / one electric rank-red; Bricolage Grotesque display, JetBrains Mono datasheet metadata, Newsreader italic for the critic's verdict lines.
- Rank hierarchy is legible at a glance: #1 is large and red, 2–3 solid ink, 4+ quiet outlines; pins drop in by rank.

Want me to push further on any one screen, add more dish indexes to the home cover, or design the poster at true export dimensions for sharing?

