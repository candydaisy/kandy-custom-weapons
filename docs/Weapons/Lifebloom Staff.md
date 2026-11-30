---
type: weapon
category: Relic
sin: ""
virtue_planned: "Kindness"
base_item: "golden hoe"
command: "kandy:lifebloom/give"
source_path: "data/kandy/function/lifebloom"
files: 11
lines: 81
tags: [kandy, weapon, relic]
---

# Lifebloom Staff

`data/kandy/function/lifebloom/` · **11 functions, 81 lines** · give: `/function kandy:lifebloom/give`

**Relic.** Base item: golden hoe.

> [!note] Planned for the Virtues as the **Kindness** item (`virtue/holders.mcfunction` already detects it). See [[Virtue Core]].

Design doc: [[Lifebloom Staff (design)]]

## What it does

Healer: 4 attack damage, 1.2 attack speed. Right-click: Mending Pulse, instantly heals teammates within 6 blocks for 4 HP, plus Regeneration I 4s for those at 10 HP or less (12s cooldown). Keep holding 2s: Sanctuary, a 5-block aura that follows you for 10s, giving you and teammates Regeneration II and monsters Slowness I (30s cooldown). Charged hits on mobs heal your most hurt teammate within 8 blocks by about 1 HP. Only helps your team (see Teams). Downside: your own Pulse is only Regeneration I for 3s.

- **Core:** Bloom Core
- **Core recipe:** Golden Apple center, 4 Glistering Melon Slices on the sides, 4 Flowering Azaleas in the corners
- **Unlocks when you get:** Brewing any potion or getting a Golden Apple
- **Forge with:** Golden Hoe + Honeycomb

## How it is wired

- Detected each tick by [[Item Detection]] (`holders.mcfunction`).
- Recharging skills show on the [[HUD Boss Bars]].
- Crafted through [[Crafting and Cores]].

---
Back to [[Home]] · [[Weapons.base]] · [[Item Detection]]
