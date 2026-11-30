---
type: charm
category: Virtue
sin: ""
virtue: "Temperance"
base_item: "bone"
command: "kandy:virtue/temperance/charm/give"
source_path: "data/kandy/function/virtue/temperance/charm"
files: 15
lines: 98
tags: [kandy, charm, virtue]
---

# Ascetic's Rosary

`data/kandy/function/virtue/temperance/charm/` · **15 functions, 98 lines** · give: `/function kandy:virtue/temperance/charm/give`

**Virtue of Temperance.** Base item: bone.

> [!note] Was **Reaper's Knuckle** before the virtues; old Reaper's Knuckles still count as this charm.

Design doc: [[Reaper's Knuckle (design)]]

## What it does

With 4 to 7 shanks of hunger: Resistance I and +5% speed. **Discipline:** food fills you about half as much; golden carrots and enchanted golden apples sicken you; max health capped at 10 hearts; no Absorption or Health Boost.

- **Core:** Ascetic Core
- **Core recipe (center / sides / corners):** Skeleton Skull / Bone Blocks / Soul Sand
- **Forge with:** Bone + String

## How it is wired

- Detected each tick by [[Virtue Core]] (`virtue/holders.mcfunction`); the set, atonement and tempering tax are listed there and in [[Quarrel and Atonement]].
- Recharging skills show on the [[HUD Boss Bars]].
- Crafted through [[Crafting and Cores]].

---
Back to [[Home]] · [[Charms.base]] · [[Virtue Core]]
