---
type: weapon
category: Relic
sin: ""
virtue_planned: "Humility"
base_item: "mace"
command: "kandy:worldbreaker/give"
source_path: "data/kandy/function/worldbreaker"
files: 12
lines: 62
tags: [kandy, weapon, relic]
---

# World Breaker

`data/kandy/function/worldbreaker/` · **12 functions, 62 lines** · give: `/function kandy:worldbreaker/give`

**Relic.** Base item: mace.

> [!note] Planned for the Virtues as the **Humility** item (`virtue/holders.mcfunction` already detects it). See [[Virtue Core]].

## What it does

Charged hits drag enemies toward you for 3 seconds. Start sneaking while holding it for Event Horizon: everything within 10 blocks is pulled in for up to 5s while you keep sneaking, and you're heavily slowed (25s cooldown once it ends; letting go of Sneak or switching items ends it early). Sneak-attack while airborne to slam the target down for +6 damage.

- **Core:** Gravity Core
- **Core recipe:** Nether Star center, 4 Crying Obsidian on the sides, 4 Obsidian in the corners
- **Unlocks when you get:** Nether Star
- **Forge with:** Mace + Anvil

## How it is wired

- Detected each tick by [[Item Detection]] (`holders.mcfunction`).
- Recharging skills show on the [[HUD Boss Bars]].
- Crafted through [[Crafting and Cores]].

---
Back to [[Home]] · [[Weapons.base]] · [[Item Detection]]
