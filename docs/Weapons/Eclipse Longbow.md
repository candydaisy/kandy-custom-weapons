---
type: weapon
category: Virtue
sin: ""
virtue: "Chastity"
base_item: "bow"
command: "kandy:virtue/chastity/weapon/give"
source_path: "data/kandy/function/virtue/chastity/weapon"
files: 30
lines: 325
tags: [kandy, weapon, virtue]
---

# Eclipse Longbow

`data/kandy/function/virtue/chastity/weapon/` · **30 functions, 325 lines** · give: `/function kandy:virtue/chastity/weapon/give`

**Virtue of Chastity.** Base item: bow.

Design doc: [[Eclipse Longbow (design)]]

## What it does

Arrows +15%, pierce 3. Pure Light: full-draw hits give Glowing + Weakness I 4s and strip a buff from players. Untouchable Sanctum: foes sprinting within 5 blocks are thrown back and slowed. Full draw off cooldown: Collapsing Singularity, a 5s ward (7-block radius) that pulls foes in, hurts them, and seals their sin and virtue actives (14s). Sneak while an arrow flies: Shadow Warp (10s, 2 HP).

## Tiers

T2 after 25 cleanses (buffs stripped or Catalyst cleanses, bow in hand): 7s ward, pierce 4. T3 after 30 full-draw hits without being struck in melee: silence lingers 2s, Catalyst cooldown 10s.

- **Core:** Chastity Core

## How it is wired

- Detected each tick by [[Virtue Core]] (`virtue/holders.mcfunction`); the set, atonement and tempering tax are listed there and in [[Quarrel and Atonement]].
- Recharging skills show on the [[HUD Boss Bars]].
- Crafted through [[Crafting and Cores]].

---
Back to [[Home]] · [[Weapons.base]] · [[Virtue Core]]
