---
type: charm
category: Trinket
sin: ""
virtue_planned: ""
base_item: "charm"
command: "kandy:abyssal_pearl/give"
source_path: "data/kandy/function/abyssal_pearl"
files: 9
lines: 60
tags: [kandy, charm, trinket]
---

# Abyssal Pearl

`data/kandy/function/abyssal_pearl/` · **9 functions, 60 lines** · give: `/function kandy:abyssal_pearl/give`

**Trinket.** Base item: charm.

Design doc: [[Abyssal Pearl (design)]]

## What it does

In water: Water Breathing, Dolphin's Grace, Night Vision while submerged, land-speed mining. Double-tap Jump in water for an 8-block dash (5s cooldown).

- **Core recipe (center / sides / corners):** Conduit / Nautilus Shells / Sea Lanterns
- **Unlocks when you:** Loot shipwreck treasure or get prismarine shards/crystals
- **Forge with:** Heart of the Sea + Bucket of Pufferfish

## How it is wired

- Detected each tick by [[Item Detection]] (`holders.mcfunction`).
- Recharging skills show on the [[HUD Boss Bars]].
- Crafted through [[Crafting and Cores]].

---
Back to [[Home]] · [[Charms.base]] · [[Item Detection]]
