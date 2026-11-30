---
type: charm
category: Virtue
sin: ""
virtue: "Humility"
base_item: "flint"
command: "kandy:virtue/humility/charm/give"
source_path: "data/kandy/function/virtue/humility/charm"
files: 7
lines: 25
tags: [kandy, charm, virtue]
---

# Humble Stone

`data/kandy/function/virtue/humility/charm/` · **7 functions, 25 lines** · give: `/function kandy:virtue/humility/charm/give`

**Virtue of Humility.** Base item: flint.

> [!note] Was **Predator's Fang** before the virtues; old Predator's Fangs still count as this charm.

Design doc: [[Predator's Fang (design)]]

## What it does

+20% damage to foes with more health than you. **Discipline:** no Strength or Speed from potions or sins.

- **Core:** Humble Core
- **Core recipe (center / sides / corners):** Goat Horn / Bones / Flint
- **Forge with:** Flint + Clay Ball

## How it is wired

- Detected each tick by [[Virtue Core]] (`virtue/holders.mcfunction`); the set, atonement and tempering tax are listed there and in [[Quarrel and Atonement]].
- Recharging skills show on the [[HUD Boss Bars]].
- Crafted through [[Crafting and Cores]].

---
Back to [[Home]] · [[Charms.base]] · [[Virtue Core]]
