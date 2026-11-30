---
type: charm
category: Trinket
sin: ""
virtue_planned: "Patience"
base_item: "charm"
command: "kandy:stormcaller_coil/give"
source_path: "data/kandy/function/stormcaller_coil"
files: 8
lines: 70
tags: [kandy, charm, trinket]
---

# Stormcaller Coil

`data/kandy/function/stormcaller_coil/` · **8 functions, 70 lines** · give: `/function kandy:stormcaller_coil/give`

**Trinket.** Base item: charm.

> [!note] Planned for the Virtues as the **Patience** item (`virtue/holders.mcfunction` already detects it). See [[Virtue Core]].

Design doc: [[Stormcaller Coil (design)]]

## What it does

Sprinting builds Static; at 100% your next charged hit adds +4 armor-piercing lightning damage and Slowness II for 1s. Speed I in the rain. Downside: in thunderstorms, a 1-in-5 chance every 30s of being struck for 3.

- **Core recipe (center / sides / corners):** Lightning Rod / Copper Blocks / Redstone
- **Unlocks when you:** Get a Lightning Rod or be in a thunderstorm
- **Forge with:** Copper Ingot + Glowstone Dust

## How it is wired

- Detected each tick by [[Item Detection]] (`holders.mcfunction`).
- Recharging skills show on the [[HUD Boss Bars]].
- Crafted through [[Crafting and Cores]].

---
Back to [[Home]] · [[Charms.base]] · [[Item Detection]]
