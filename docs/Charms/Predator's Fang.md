---
type: charm
category: Trinket
sin: ""
virtue_planned: "Humility"
base_item: "charm"
command: "kandy:predators_fang/give"
source_path: "data/kandy/function/predators_fang"
files: 7
lines: 37
tags: [kandy, charm, trinket]
---

# Predator's Fang

`data/kandy/function/predators_fang/` · **7 functions, 37 lines** · give: `/function kandy:predators_fang/give`

**Trinket.** Base item: charm.

> [!note] Planned for the Virtues as the **Humility** item (`virtue/holders.mcfunction` already detects it). See [[Virtue Core]].

Design doc: [[Predator's Fang (design)]]

## What it does

Charged hits on targets below 30% health deal +3 damage; kills that way give Speed I for 3s. Downside: -2 max health.

- **Core recipe (center / sides / corners):** Goat Horn / Bones / Flint
- **Unlocks when you:** Kill a Wolf, Fox or Ocelot
- **Forge with:** Flint + Rotten Flesh

## How it is wired

- Detected each tick by [[Item Detection]] (`holders.mcfunction`).
- Recharging skills show on the [[HUD Boss Bars]].
- Crafted through [[Crafting and Cores]].

---
Back to [[Home]] · [[Charms.base]] · [[Item Detection]]
