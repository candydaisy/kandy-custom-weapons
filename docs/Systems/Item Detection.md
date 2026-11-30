---
type: system
side: server
module: holders
lines: 104
source_path: "data/kandy/function/holders.mcfunction"
tags: [kandy, system]
---

# Item Detection

`holders.mcfunction` · **104 lines**

Once per tick, works out who holds or carries each **relic and trinket**, and stores the answer as player tags. Every other function then just checks a tag instead of re-scanning the inventory. Sins and virtues have their own versions in [[Sin Core]] (`sin/holders`) and [[Virtue Core]] (`virtue/holders`).

Items are recognised by `custom_data`: relics by `ability:"Gravity"|"Tempest"|"Eclipse"|"Lifebloom"|"Warhorn"`, trinkets by `charm:"Zephyr"|...`.

| Tag | Meaning |
|---|---|
| `kandy.main.<weapon>` | in the main hand |
| `kandy.inv.<weapon>` | anywhere in the inventory or offhand |
| `kandy.hold.warhorn` | Warhorn in either hand (it can be blown from both) |
| `kandy.charm.<charm>` | trinket anywhere, offhand included |
| `kandy.immune` | creative or spectator: can't be pulled by World Breaker |

All tags are removed at the top of the function and re-added, so nothing goes stale.

Related: [[HUD Boss Bars]] (reads these tags) · [[Per-tick item detection cost]] · [[Weapons.base]] · [[Charms.base]]

---
Back to [[Home]] · [[System Map.canvas]]
