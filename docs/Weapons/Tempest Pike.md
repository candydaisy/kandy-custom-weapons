---
type: weapon
category: Relic
sin: ""
virtue_planned: "Diligence"
base_item: "trident"
command: "kandy:tempest/give"
source_path: "data/kandy/function/tempest"
files: 24
lines: 242
tags: [kandy, weapon, relic]
---

# Tempest Pike

`data/kandy/function/tempest/` · **24 functions, 242 lines** · give: `/function kandy:tempest/give`

**Relic.** Base item: trident.

> [!note] Planned for the Virtues as the **Diligence** item (`virtue/holders.mcfunction` already detects it). See [[Virtue Core]].

Design doc: [[Tempest Pike (design)]]

## What it does

9 attack damage, 1.2 attack speed, +0.5 reach. Charged and thrown hits arc lightning to the 2 nearest creatures within 6 blocks (3 armor-piercing damage + Slowness II for 2s). Jump again midair: Gale Surge, a 6-block dash that hits what you pass for 3 and cancels fall damage (4s cooldown). Sneak + charged melee hit, or any thrown hit: Skyward Wrath strikes the nearest other creature within 12 blocks of the one you hit (or that one, if nobody else is near) for 8 armor-piercing damage within 3 blocks and launches targets (10s cooldown).

- **Core:** Tempest Core
- **Core recipe:** Heart of the Sea center, 4 Lightning Rods on the sides, 4 Copper Blocks in the corners
- **Unlocks when you get:** Lightning Rod or Heart of the Sea
- **Forge with:** Trident + Nautilus Shell

## How it is wired

- Detected each tick by [[Item Detection]] (`holders.mcfunction`).
- Recharging skills show on the [[HUD Boss Bars]].
- Crafted through [[Crafting and Cores]].

---
Back to [[Home]] · [[Weapons.base]] · [[Item Detection]]
