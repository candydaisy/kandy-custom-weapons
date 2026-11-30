---
type: charm
category: Trinket
sin: ""
virtue_planned: "Chastity"
base_item: "charm"
command: "kandy:alchemist/give"
source_path: "data/kandy/function/alchemist"
files: 11
lines: 227
tags: [kandy, charm, trinket]
---

# Alchemist Catalyst

`data/kandy/function/alchemist/` · **11 functions, 227 lines** · give: `/function kandy:alchemist/give`

**Trinket.** Base item: charm.

> [!note] Planned for the Virtues as the **Chastity** item (`virtue/holders.mcfunction` already detects it). See [[Virtue Core]].

Design doc: [[Alchemist Catalyst (design)]]

## What it does

Cleanses Poison, Wither, Slowness, Weakness, Mining Fatigue, Darkness and Blindness into brief buffs (15s cooldown); leaves Blood Pact / World Breaker drawbacks alone. Beneficial potions (drunk, splash or lingering) last 50% longer (max 8 min). Carrying 3+ brewed potions: +1 max heart.

- **Core recipe (center / sides / corners):** Brewing Stand / Golden Carrots / Amethyst Clusters
- **Unlocks when you:** Brew a potion or get an Amethyst Cluster
- **Forge with:** Amethyst Shard + Honey Bottle

## How it is wired

- Detected each tick by [[Item Detection]] (`holders.mcfunction`).
- Recharging skills show on the [[HUD Boss Bars]].
- Crafted through [[Crafting and Cores]].

---
Back to [[Home]] · [[Charms.base]] · [[Item Detection]]
