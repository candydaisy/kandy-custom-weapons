---
type: charm
category: Virtue
sin: ""
virtue: "Chastity"
base_item: "amethyst shard"
command: "kandy:virtue/chastity/charm/give"
source_path: "data/kandy/function/virtue/chastity/charm"
files: 14
lines: 282
tags: [kandy, charm, virtue]
---

# Alchemist Catalyst

`data/kandy/function/virtue/chastity/charm/` · **14 functions, 282 lines** · give: `/function kandy:virtue/chastity/charm/give`

**Virtue of Chastity.** Base item: amethyst shard.

Design doc: [[Alchemist Catalyst (design)]]

## What it does

Cleanses Poison, Wither, Slowness, Weakness, Mining Fatigue, Darkness and Blindness into brief buffs (15s cooldown). Beneficial potions last 50% longer (max 8 min). 3+ brewed potions carried: +1 max heart. **Discipline:** no Strength from potions or sins; rotten flesh, spider eyes, pufferfish and chorus fruit sicken you.

- **Core:** Apothecary Core
- **Core recipe (center / sides / corners):** Brewing Stand / Golden Carrots / Amethyst Clusters
- **Forge with:** Amethyst Shard + Honey Bottle

## How it is wired

- Detected each tick by [[Virtue Core]] (`virtue/holders.mcfunction`); the set, atonement and tempering tax are listed there and in [[Quarrel and Atonement]].
- Recharging skills show on the [[HUD Boss Bars]].
- Crafted through [[Crafting and Cores]].

---
Back to [[Home]] · [[Charms.base]] · [[Virtue Core]]
