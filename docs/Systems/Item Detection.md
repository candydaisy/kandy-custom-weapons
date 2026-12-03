---
type: system
side: server
module: holders
lines: 50
source_path: "data/kandy/function/holders.mcfunction"
tags: [kandy, system]
---

# Item Detection

`holders.mcfunction` + `holders_player.mcfunction` · **50 lines**

Once per tick, works out who carries each **trinket**, and stores the answer as player tags. Every other function then just checks a tag instead of re-scanning the inventory. Sins and virtues have their own versions in [[Sin Core]] (`sin/holders`) and [[Virtue Core]] (`virtue/holders`).

Trinkets are recognised by `custom_data`: `charm:"Zephyr"|...`. Every pack item also carries the shared key `kandy:1b`. The old relics and the trinkets that became virtue items are detected by `virtue/holders`.

| Tag | Meaning |
|---|---|
| `kandy.charm.<charm>` | trinket anywhere, offhand included |
| `kandy.immune` | creative or spectator: can't be pulled or caught by area abilities |

All tags are removed at the top of the function and re-added, so nothing goes stale. The `if items` checks run as each player in `holders_player`, and only for players who carry a pack item (`custom_data~{kandy:1b}`, in `container.*` or the offhand), so other data packs' items cost nothing.

**Migration:** before the checks, `holders` looks for pack items that are missing `kandy:1b` (made before the key existed, or pre-revamp items with only their old `ability:`/`charm:` keys). A player carrying one runs `migrate/player`, which runs `migrate/slot` on all 37 slots: old keys get their sin/virtue data as tier 1 (Blood Pact Blade and the dagger through their `migrate`, virtue weapons through `stamp`), then every pack item gets `kandy:1b`. Each item is migrated once. Items in chests are migrated when a player picks them up. `sin/holders` and `virtue/holders` work the same way with their own `_player` files.

Related: [[HUD Boss Bars]] (reads these tags) · [[Per-tick item detection cost]] · [[Weapons.base]] · [[Charms.base]]

---
Back to [[Home]] · [[System Map.canvas]]
