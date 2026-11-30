---
type: charm
category: Trinket
sin: ""
virtue_planned: ""
base_item: "charm"
command: "kandy:reapers_knuckle/give"
source_path: "data/kandy/function/reapers_knuckle"
files: 10
lines: 48
tags: [kandy, charm, trinket]
---

# Reaper's Knuckle

`data/kandy/function/reapers_knuckle/` · **10 functions, 48 lines** · give: `/function kandy:reapers_knuckle/give`

**Trinket.** Base item: charm.

Design doc: [[Reaper's Knuckle (design)]]

## What it does

Each kill adds 1 max heart (max 4, 45s) and heals it; a player kill gives all 4. Downside: undead deal +1 damage to you.

- **Core recipe (center / sides / corners):** Skeleton Skull / Bone Blocks / Soul Sand
- **Unlocks when you:** Kill a Skeleton or Zombie
- **Forge with:** Bone + Echo Shard

## How it is wired

- Detected each tick by [[Item Detection]] (`holders.mcfunction`).
- Recharging skills show on the [[HUD Boss Bars]].
- Crafted through [[Crafting and Cores]].

---
Back to [[Home]] · [[Charms.base]] · [[Item Detection]]
