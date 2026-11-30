---
type: weapon
category: Virtue
sin: ""
virtue: "Humility"
base_item: "mace"
command: "kandy:virtue/humility/weapon/give"
source_path: "data/kandy/function/virtue/humility/weapon"
files: 25
lines: 201
tags: [kandy, weapon, virtue]
---

# World Breaker

`data/kandy/function/virtue/humility/weapon/` · **25 functions, 201 lines** · give: `/function kandy:virtue/humility/weapon/give`

**Virtue of Humility.** Base item: mace.

## What it does

Lowly Stance: +15% damage to foes level with or above you, +2 armor toughness while sneaking. Charged hits drag foes in for 3s and Ground them (no jumping or levitating, so no Dragoon Leap) for 3s. Sneak-attack midair to slam for +6. Hold Sneak 1s: Event Horizon drags everything within 8 blocks (not teammates) down and in for 4s (20s cooldown).

## Tiers

T2 after 15 foes pulled from the air: 10-block pull, 4s Grounded. T3 after 20 kills on foes with more max health than your health: Resistance III from the set, slams quake 6 damage within 4 blocks.

- **Core:** Humility Core

## How it is wired

- Detected each tick by [[Virtue Core]] (`virtue/holders.mcfunction`); the set, atonement and tempering tax are listed there and in [[Quarrel and Atonement]].
- Recharging skills show on the [[HUD Boss Bars]].
- Crafted through [[Crafting and Cores]].

---
Back to [[Home]] · [[Weapons.base]] · [[Virtue Core]]
