---
type: charm
category: Trinket
sin: ""
virtue_planned: ""
base_item: "charm"
command: "kandy:enderbrace/give"
source_path: "data/kandy/function/enderbrace"
files: 10
lines: 64
tags: [kandy, charm, trinket]
---

# Enderbrace

`data/kandy/function/enderbrace/` · **10 functions, 64 lines** · give: `/function kandy:enderbrace/give`

**Trinket.** Base item: charm.

Design doc: [[Enderbrace (design)]]

## What it does

Double-tap Sneak: blink up to 10 blocks where you look, never into blocks (12s cooldown). Downside: 2 damage every 2s in water or rain.

- **Core recipe (center / sides / corners):** Chorus Flower / Ender Pearls / Popped Chorus Fruit
- **Unlocks when you:** Eat Chorus Fruit or enter the End
- **Forge with:** Popped Chorus Fruit + Shulker Shell

## How it is wired

- Detected each tick by [[Item Detection]] (`holders.mcfunction`).
- Recharging skills show on the [[HUD Boss Bars]].
- Crafted through [[Crafting and Cores]].

---
Back to [[Home]] · [[Charms.base]] · [[Item Detection]]
