---
type: weapon
category: Virtue
sin: ""
virtue: "Kindness"
base_item: "golden hoe"
command: "kandy:virtue/kindness/weapon/give"
source_path: "data/kandy/function/virtue/kindness/weapon"
files: 18
lines: 141
tags: [kandy, weapon, virtue]
---

# Lifebloom Staff

`data/kandy/function/virtue/kindness/weapon/` · **18 functions, 141 lines** · give: `/function kandy:virtue/kindness/weapon/give`

**Virtue of Kindness.** Base item: golden hoe.

Design doc: [[Lifebloom Staff (design)]]

## What it does

Right-click: Mending Pulse heals teammates within 8 blocks ~2 hearts (12s). Hold 2s: Sanctuary, a 10s aura of Regeneration II that slows monsters (30s). Charged hits on mobs heal your most hurt teammate within 16 blocks. **Discipline:** your own share of a Pulse is only a gentle Regeneration.

## Tiers

T2 after 100 hearts healed: 10-block Pulse, more healing. T3 after 10 lives shielded by the Whistle: 14s Sanctuary with Resistance I.

- **Core:** Bloom Core

## How it is wired

- Detected each tick by [[Virtue Core]] (`virtue/holders.mcfunction`); the set, atonement and tempering tax are listed there and in [[Quarrel and Atonement]].
- Recharging skills show on the [[HUD Boss Bars]].
- Crafted through [[Crafting and Cores]].
- Right-click is caught by the `virtue/kindness/using` advancement, which needs the staff's `consumable` component (a golden hoe has no use action of its own). Healer's Oath needs a charged hit of 3.4+, from the +3 attack modifier. `recipe/lifebloom.json` and `give_tier` must both carry these, or the staff goes dead.

---
Back to [[Home]] · [[Weapons.base]] · [[Virtue Core]]
