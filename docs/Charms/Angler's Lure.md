---
type: charm
category: Trinket
sin: ""
virtue_planned: ""
base_item: "charm"
command: "kandy:anglers_lure/give"
source_path: "data/kandy/function/anglers_lure"
files: 8
lines: 29
tags: [kandy, charm, trinket]
---

# Angler's Lure

`data/kandy/function/anglers_lure/` · **8 functions, 29 lines** · give: `/function kandy:anglers_lure/give`

**Trinket.** Base item: charm.

Design doc: [[Angler's Lure (design)]]

## What it does

Holding a fishing rod: Luck II. Each catch restores 1 hunger and has a 20% chance of a second catch. Downside: Slowness I while holding a fishing rod.

- **Core recipe (center / sides / corners):** Fishing Rod / String / Lily Pads
- **Unlocks when you:** Catch anything with a fishing rod
- **Forge with:** Lily Pad + Tropical Fish

## How it is wired

- Detected each tick by [[Item Detection]] (`holders.mcfunction`).
- Recharging skills show on the [[HUD Boss Bars]].
- Crafted through [[Crafting and Cores]].

---
Back to [[Home]] · [[Charms.base]] · [[Item Detection]]
