---
type: charm
category: Trinket
sin: ""
virtue_planned: ""
base_item: "charm"
command: "kandy:void_talisman/give"
source_path: "data/kandy/function/void_talisman"
files: 14
lines: 115
tags: [kandy, charm, trinket]
---

# Void Talisman

`data/kandy/function/void_talisman/` · **14 functions, 115 lines** · give: `/function kandy:void_talisman/give`

**Trinket.** Base item: charm.

Design doc: [[Void Talisman (design)]]

## What it does

Falling into the void returns you to safe ground (120s cooldown). Sneak in low light for 2s to turn Invisible; standing up, attacking or getting hurt breaks it.

- **Core recipe (center / sides / corners):** Sculk Catalyst / Echo Shards / Crying Obsidian
- **Unlocks when you:** Enter the End or loot an Ancient City chest
- **Forge with:** Echo Shard + Chorus Fruit

## How it is wired

- Detected each tick by [[Item Detection]] (`holders.mcfunction`).
- Recharging skills show on the [[HUD Boss Bars]].
- Crafted through [[Crafting and Cores]].

---
Back to [[Home]] · [[Charms.base]] · [[Item Detection]]
