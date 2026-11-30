---
type: charm
category: Virtue
sin: ""
virtue: "Charity"
base_item: "emerald"
command: "kandy:virtue/charity/charm/give"
source_path: "data/kandy/function/virtue/charity/charm"
files: 12
lines: 103
tags: [kandy, charm, virtue]
---

# Merchant's Sigil

`data/kandy/function/virtue/charity/charm/` · **12 functions, 103 lines** · give: `/function kandy:virtue/charity/charm/give`

**Virtue of Charity.** Base item: emerald.

Design doc: [[Merchant's Sigil (design)]]

## What it does

Hero of the Village I and Luck II. Each trade (5s cooldown) gives you an emerald and teammates within 16 blocks 3 XP. **Discipline:** The Tithe, a quarter of the XP, emeralds and gold you pick up goes to a teammate within 16 blocks; alone, a fifth is lost.

- **Core:** Guild Core
- **Core recipe (center / sides / corners):** Emerald Block / Gold Ingots / Books
- **Forge with:** Emerald + Bell

## How it is wired

- Detected each tick by [[Virtue Core]] (`virtue/holders.mcfunction`); the set, atonement and tempering tax are listed there and in [[Quarrel and Atonement]].
- Recharging skills show on the [[HUD Boss Bars]].
- Crafted through [[Crafting and Cores]].

---
Back to [[Home]] · [[Charms.base]] · [[Virtue Core]]
