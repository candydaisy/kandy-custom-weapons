---
type: weapon
category: Relic
sin: ""
virtue_planned: "Chastity"
base_item: "bow"
command: "kandy:eclipse/give"
source_path: "data/kandy/function/eclipse"
files: 24
lines: 233
tags: [kandy, weapon, relic]
---

# Eclipse Longbow

`data/kandy/function/eclipse/` · **24 functions, 233 lines** · give: `/function kandy:eclipse/give`

**Relic.** Base item: bow.

> [!note] Planned for the Virtues as the **Chastity** item (`virtue/holders.mcfunction` already detects it). See [[Virtue Core]].

Design doc: [[Eclipse Longbow (design)]]

## What it does

Arrows pierce up to 3 targets and deal 15% more; full-draw hits give Glowing 3s + Darkness 1s. A full-draw shot off cooldown becomes a Singularity Arrow: a 2.5s vortex that pulls within 5 blocks (players weakly), ticks 1 damage every 0.5s, then implodes for 6 (12s cooldown). Start sneaking while your arrow flies to Shadow Warp to it, only onto a safe spot (10s cooldown). Downside: Shadow Warp costs 2 HP.

- **Core:** Eclipse Core
- **Core recipe:** Ender Eye center, 4 Crying Obsidian on the sides, 4 Ender Pearls in the corners
- **Unlocks when you get:** Ender Eye or Dragon's Breath
- **Forge with:** Bow + Dragon's Breath

## How it is wired

- Detected each tick by [[Item Detection]] (`holders.mcfunction`).
- Recharging skills show on the [[HUD Boss Bars]].
- Crafted through [[Crafting and Cores]].

---
Back to [[Home]] · [[Weapons.base]] · [[Item Detection]]
