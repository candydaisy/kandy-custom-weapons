---
type: charm
category: Virtue
sin: ""
virtue: "Diligence"
base_item: "brick"
command: "kandy:virtue/diligence/charm/give"
source_path: "data/kandy/function/virtue/diligence/charm"
files: 12
lines: 102
tags: [kandy, charm, virtue]
---

# Tinker's Whetstone

`data/kandy/function/virtue/diligence/charm/` · **12 functions, 102 lines** · give: `/function kandy:virtue/diligence/charm/give`

**Virtue of Diligence.** Base item: brick.

Design doc: [[Tinker's Whetstone (design)]]

## What it does

Mends your held item 1 durability every 5s. Sneak still 2s with a weapon: +1.5 attack damage for 20s (60s). **Discipline:** idle for 1s, -10% attack speed; still for 4s, Mining Fatigue until you move.

- **Core:** Tinker Core
- **Core recipe (center / sides / corners):** Anvil / Iron Ingots / Flint
- **Forge with:** Brick + Grindstone

## How it is wired

- Detected each tick by [[Virtue Core]] (`virtue/holders.mcfunction`); the set, atonement and tempering tax are listed there and in [[Quarrel and Atonement]].
- Recharging skills show on the [[HUD Boss Bars]].
- Crafted through [[Crafting and Cores]].

---
Back to [[Home]] · [[Charms.base]] · [[Virtue Core]]
