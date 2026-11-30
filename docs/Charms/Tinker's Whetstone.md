---
type: charm
category: Trinket
sin: ""
virtue_planned: "Diligence"
base_item: "charm"
command: "kandy:tinkers_whetstone/give"
source_path: "data/kandy/function/tinkers_whetstone"
files: 11
lines: 73
tags: [kandy, charm, trinket]
---

# Tinker's Whetstone

`data/kandy/function/tinkers_whetstone/` · **11 functions, 73 lines** · give: `/function kandy:tinkers_whetstone/give`

**Trinket.** Base item: charm.

> [!note] Planned for the Virtues as the **Diligence** item (`virtue/holders.mcfunction` already detects it). See [[Virtue Core]].

Design doc: [[Tinker's Whetstone (design)]]

## What it does

Mends your held item by 1 durability every 5s. Sneak still for 2s with a weapon: +1 attack damage for 20s (60s cooldown). Downside: -10% attack speed.

- **Core recipe (center / sides / corners):** Anvil / Iron Ingots / Flint
- **Unlocks when you:** Get an Anvil or Grindstone
- **Forge with:** Brick + Grindstone

## How it is wired

- Detected each tick by [[Item Detection]] (`holders.mcfunction`).
- Recharging skills show on the [[HUD Boss Bars]].
- Crafted through [[Crafting and Cores]].

---
Back to [[Home]] · [[Charms.base]] · [[Item Detection]]
