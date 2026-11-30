---
type: charm
category: Trinket
sin: ""
virtue_planned: ""
base_item: "charm"
command: "kandy:molten_core/give"
source_path: "data/kandy/function/molten_core"
files: 10
lines: 49
tags: [kandy, charm, trinket]
---

# Molten Core

`data/kandy/function/molten_core/` · **10 functions, 49 lines** · give: `/function kandy:molten_core/give`

**Trinket.** Base item: charm.

Design doc: [[Molten Core (design)]]

## What it does

Fire Resistance. In lava: Speed II and slow Regeneration. Melee attackers take 2 fire damage and catch fire (1s cooldown). Nearby fireballs fizzle; flaming arrows are snuffed.

- **Core recipe (center / sides / corners):** Blaze Rod / Magma Blocks / Nether Bricks
- **Unlocks when you:** Enter the Nether or get a Blaze Rod
- **Forge with:** Magma Cream + Lava Bucket

## How it is wired

- Detected each tick by [[Item Detection]] (`holders.mcfunction`).
- Recharging skills show on the [[HUD Boss Bars]].
- Crafted through [[Crafting and Cores]].

---
Back to [[Home]] · [[Charms.base]] · [[Item Detection]]
