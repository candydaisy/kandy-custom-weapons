---
type: system
side: server
module: load + tick
lines: 122
source_path: "data/kandy/function/load.mcfunction"
tags: [kandy, system]
---

# Load and Tick

`load.mcfunction` (85 lines) · `tick.mcfunction` (37 lines) · hooked via `data/minecraft/tags/function/load.json` and `tick.json`

The two entry points. Everything else runs because one of these calls it.

**Load** (on `/reload` or world start):
1. Prints "Kandy Loaded!!" with a clickable **[Open menu]** ([[Menu and Give Commands]]).
2. Calls every `setup` function: [[HUD Boss Bars]], [[Teams]], then each relic, [[Sin Core]], [[Virtue Core]], then each trinket. Setups create scoreboards.
3. Revokes every hit/hurt/kill advancement. An advancement stays granted if its reward function failed, which would silently disable that weapon ([[Advancement Triggers]]).
4. Clears temporary command storage (`kandy:void_talisman pos`, `kandy:hud k`, ...) so stale data can't block macro arguments.
5. Removes attribute modifiers left by older pack versions (`blood_dmg`, `momentum`).

**Tick** (every game tick, 20/s), in this order:
1. `kandy:holders`: [[Item Detection]] for relics and trinkets.
2. `team/tick`: [[Teams]] trigger handling.
3. World Breaker `pull`, `skill`, `visual`.
4. `virtue/holders` **before** `sin/tick`, so the sins can see virtue charms for atonement ([[Quarrel and Atonement]]).
5. `sin/tick` ([[Sin Core]]), `virtue/tick` ([[Virtue Core]]).
6. Each relic's tick, then each trinket's tick.
7. `hud/tick` last, so boss bars show this tick's cooldowns.

> [!warning] Order matters. Moving `hud/tick` up shows cooldowns one tick late; moving `virtue/holders` after `sin/tick` breaks atonement.

Related: [[Uninstall]] · [[Per-tick item detection cost]]

---
Back to [[Home]] · [[System Map.canvas]]
