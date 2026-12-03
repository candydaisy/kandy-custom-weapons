---
type: system
side: server
module: holders
lines: 58
source_path: "data/kandy/function/holders.mcfunction"
tags: [kandy, system]
---

# Item Detection

`holders.mcfunction` + `holders_player.mcfunction` · **58 lines**

Once per tick, works out who carries each **trinket**, and stores the answer as player tags. Every other function then just checks a tag instead of re-scanning the inventory. Sins and virtues have their own versions in [[Sin Core]] (`sin/holders`) and [[Virtue Core]] (`virtue/holders`).

Trinkets are recognised by `custom_data`: `charm:"Zephyr"|...`. The old relics and the trinkets that became virtue items (their `ability:`/`charm:` keys) are detected by `virtue/holders` now.

| Tag | Meaning |
|---|---|
| `kandy.charm.<charm>` | trinket anywhere, offhand included |
| `kandy.immune` | creative or spectator: can't be pulled or caught by area abilities |

All tags are removed at the top of the function and re-added, so nothing goes stale. The `if items` checks run as each player in `holders_player`, and only for players who carry an item with `custom_data` (in `container.*` or the offhand). `sin/holders` and `virtue/holders` work the same way with their own `_player` files.

Related: [[HUD Boss Bars]] (reads these tags) · [[Per-tick item detection cost]] · [[Weapons.base]] · [[Charms.base]]

---
Back to [[Home]] · [[System Map.canvas]]
