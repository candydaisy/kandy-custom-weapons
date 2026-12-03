---
type: weapon
category: Virtue
sin: ""
virtue: "Charity"
base_item: "goat horn"
command: "kandy:virtue/charity/weapon/give"
source_path: "data/kandy/function/virtue/charity/weapon"
files: 14
lines: 105
tags: [kandy, weapon, virtue]
---

# Oathbound Warhorn

`data/kandy/function/virtue/charity/weapon/` · **14 functions, 105 lines** · give: `/function kandy:virtue/charity/weapon/give`

**Virtue of Charity.** Base item: goat horn.

Design doc: [[Oathbound Warhorn (design)]]

## What it does

Either hand. Blow: Gift of Might, Strength III + Speed III for 12s to you and teammates within 16. Sneak + blow: Gift of Shelter, cleanse + Resistance II + Regeneration II for 10s. 60s shared cooldown. Benefactor: experience within 16 blocks is worth 50% more and flies to your teammates.

## Tiers

T2 after 30 teammates blessed: 16s Might with Absorption I. T3 after 100 tithes shared: 45s cooldown, Shelter adds Fire Resistance and 5s of Wither immunity.

- **Core:** Charity Core

## How it is wired

- Detected each tick by [[Virtue Core]] (`virtue/holders.mcfunction`); the set, atonement and tempering tax are listed there and in [[Quarrel and Atonement]].
- Recharging skills show on the [[HUD Boss Bars]].
- Crafted through [[Crafting and Cores]].

---
Back to [[Home]] · [[Weapons.base]] · [[Virtue Core]]
