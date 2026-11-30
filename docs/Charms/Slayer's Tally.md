---
type: charm
category: Trinket
sin: ""
virtue_planned: ""
base_item: "charm"
command: "kandy:slayers_tally/give"
source_path: "data/kandy/function/slayers_tally"
files: 13
lines: 112
tags: [kandy, charm, trinket]
---

# Slayer's Tally

`data/kandy/function/slayers_tally/` · **13 functions, 112 lines** · give: `/function kandy:slayers_tally/give`

**Trinket.** Base item: charm.

Design doc: [[Slayer's Tally (design)]]

## What it does

Each hostile kill notches its kind (zombies, skeletons, spiders, creepers, endermen, blazes, piglins, illagers, slimes, other): +2% damage against that kind, up to +30%. Never against players. Downside: dying wipes the tally.

- **Core recipe (center / sides / corners):** Book and Quill / Bones / Iron Ingots
- **Unlocks when you:** Kill a hostile mob
- **Forge with:** Paper + Ink Sac

## How it is wired

- Detected each tick by [[Item Detection]] (`holders.mcfunction`).
- Recharging skills show on the [[HUD Boss Bars]].
- Crafted through [[Crafting and Cores]].

---
Back to [[Home]] · [[Charms.base]] · [[Item Detection]]
