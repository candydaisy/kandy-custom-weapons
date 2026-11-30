---
type: charm
category: Trinket
sin: ""
virtue_planned: ""
base_item: "charm"
command: "kandy:harvesters_sheaf/give"
source_path: "data/kandy/function/harvesters_sheaf"
files: 14
lines: 120
tags: [kandy, charm, trinket]
---

# Harvester's Sheaf

`data/kandy/function/harvesters_sheaf/` · **14 functions, 120 lines** · give: `/function kandy:harvesters_sheaf/give`

**Trinket.** Base item: charm.

Design doc: [[Harvester's Sheaf (design)]]

## What it does

Crops within 5 blocks of you grow about twice as fast. Animals you breed have a 25% chance of twins. Downside: -1 attack damage.

- **Core recipe (center / sides / corners):** Composter / Hay Bales / Bone Meal
- **Unlocks when you:** Breed animals or get a Hay Bale
- **Forge with:** Wheat + Golden Carrot

## How it is wired

- Detected each tick by [[Item Detection]] (`holders.mcfunction`).
- Recharging skills show on the [[HUD Boss Bars]].
- Crafted through [[Crafting and Cores]].

---
Back to [[Home]] · [[Charms.base]] · [[Item Detection]]
