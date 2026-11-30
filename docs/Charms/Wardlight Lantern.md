---
type: charm
category: Trinket
sin: ""
virtue_planned: ""
base_item: "charm"
command: "kandy:wardlight_lantern/give"
source_path: "data/kandy/function/wardlight_lantern"
files: 11
lines: 62
tags: [kandy, charm, trinket]
---

# Wardlight Lantern

`data/kandy/function/wardlight_lantern/` · **11 functions, 62 lines** · give: `/function kandy:wardlight_lantern/give`

**Trinket.** Base item: charm.

Design doc: [[Wardlight Lantern (design)]]

## What it does

Hostile mobs can't spawn naturally within 16 blocks of you (spawners, raids and named mobs still work). Undead within 6 blocks take 1 damage every 2s and glow. Downside: Night Vision has no effect on you.

- **Core recipe (center / sides / corners):** Soul Lantern / Candles / Gold Ingots
- **Unlocks when you:** Kill or cure a Zombie Villager
- **Forge with:** Soul Lantern + Golden Apple

## How it is wired

- Detected each tick by [[Item Detection]] (`holders.mcfunction`).
- Recharging skills show on the [[HUD Boss Bars]].
- Crafted through [[Crafting and Cores]].

---
Back to [[Home]] · [[Charms.base]] · [[Item Detection]]
