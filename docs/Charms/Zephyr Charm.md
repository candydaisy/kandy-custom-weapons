---
type: charm
category: Trinket
sin: ""
virtue_planned: ""
base_item: "charm"
command: "kandy:zephyr/give"
source_path: "data/kandy/function/zephyr"
files: 8
lines: 56
tags: [kandy, charm, trinket]
---

# Zephyr Charm

`data/kandy/function/zephyr/` · **8 functions, 56 lines** · give: `/function kandy:zephyr/give`

**Trinket.** Base item: charm.

Design doc: [[Zephyr Charm (design)]]

## What it does

No fall damage. Sneak while falling to glide. Landing from 12+ blocks bursts for 4 damage and knockback (3s cooldown).

- **Core recipe (center / sides / corners):** Breeze Rod / Phantom Membranes / Feathers
- **Unlocks when you:** Get a Phantom Membrane or Breeze Rod
- **Forge with:** Feather + Wind Charge

## How it is wired

- Detected each tick by [[Item Detection]] (`holders.mcfunction`).
- Recharging skills show on the [[HUD Boss Bars]].
- Crafted through [[Crafting and Cores]].

---
Back to [[Home]] · [[Charms.base]] · [[Item Detection]]
