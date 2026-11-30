---
type: weapon
category: Virtue
sin: ""
virtue: "Diligence"
base_item: "trident"
command: "kandy:virtue/diligence/weapon/give"
source_path: "data/kandy/function/virtue/diligence/weapon"
files: 33
lines: 350
tags: [kandy, weapon, virtue]
---

# Tempest Pike

`data/kandy/function/virtue/diligence/weapon/` · **33 functions, 350 lines** · give: `/function kandy:virtue/diligence/weapon/give`

**Virtue of Diligence.** Base item: trident.

Design doc: [[Tempest Pike (design)]]

## What it does

Unceasing Momentum: each second on the move, +1% speed and attack speed (max 15%); a second still loses it. Charged and thrown hits arc to 2 foes for 3. Jump again midair: Gale Surge, a 7-block dash that hits foes for 3 (4s). Sneak-attack or a thrown hit: Skyward Wrath (10s).

## Tiers

T2 after 40 Gale Surges in a fight: 3s cooldown, Momentum up to 20%. T3 after 40 armor pieces mended by the Engine: arcs reach 4, Surges shake off Slowness.

- **Core:** Tempest Core

## How it is wired

- Detected each tick by [[Virtue Core]] (`virtue/holders.mcfunction`); the set, atonement and tempering tax are listed there and in [[Quarrel and Atonement]].
- Recharging skills show on the [[HUD Boss Bars]].
- Crafted through [[Crafting and Cores]].

---
Back to [[Home]] · [[Weapons.base]] · [[Virtue Core]]
