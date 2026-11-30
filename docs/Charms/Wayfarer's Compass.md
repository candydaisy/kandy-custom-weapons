---
type: charm
category: Trinket
sin: ""
virtue_planned: ""
base_item: "charm"
command: "kandy:wayfarers_compass/give"
source_path: "data/kandy/function/wayfarers_compass"
files: 18
lines: 234
tags: [kandy, charm, trinket]
---

# Wayfarer's Compass

`data/kandy/function/wayfarers_compass/` · **18 functions, 234 lines** · give: `/function kandy:wayfarers_compass/give`

**Trinket.** Base item: charm.

Design doc: [[Wayfarer's Compass (design)]]

## What it does

Sneak still for 3s to recall to your bed or respawn anchor (same dimension, 10 min cooldown). Downside: each recall costs 5 levels.

- **Core recipe (center / sides / corners):** Recovery Compass / Maps / Gold Ingots
- **Unlocks when you:** Sleep in a bed or use a respawn anchor
- **Forge with:** Compass + Ender Pearl

## How it is wired

- Detected each tick by [[Item Detection]] (`holders.mcfunction`).
- Recharging skills show on the [[HUD Boss Bars]].
- Crafted through [[Crafting and Cores]].

---
Back to [[Home]] · [[Charms.base]] · [[Item Detection]]
