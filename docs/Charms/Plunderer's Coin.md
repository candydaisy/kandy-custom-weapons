---
type: charm
category: Sin
sin: "Greed"
virtue_planned: ""
base_item: "charm"
command: "kandy:sin/greed/charm/give"
source_path: "data/kandy/function/sin/greed/charm"
files: 17
lines: 132
tags: [kandy, charm, sin]
---

# Plunderer's Coin

`data/kandy/function/sin/greed/charm/` · **17 functions, 132 lines** · give: `/function kandy:sin/greed/charm/give`

**Sin item** of [[Sin of Greed]]. Base item: charm.

Design doc: [[Plunderer's Coin (design)]] (original, before the sin rework)

## What it does

Mobs you kill have a 25% chance to drop their loot twice (Looting counts, bosses excluded) and drop 50% more experience. Downside: each mob kill costs 1 hunger point.

- **Core recipe (center / sides / corners):** Gold Block / Emeralds / Gold Nuggets
- **Unlocks when you:** Loot a Buried Treasure or Bastion chest
- **Forge with:** Gold Nugget + Rabbit's Foot

## How it is wired

- Detected each tick by [[Sin Core]] (`sin/holders`).
- Recharging skills show on the [[HUD Boss Bars]].
- Crafted through [[Crafting and Cores]].

---
Back to [[Home]] · [[Charms.base]] · [[Sin Core]]
