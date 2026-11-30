---
type: system
side: server
module: advancement/
lines: 0
source_path: "data/kandy/advancement"
tags: [kandy, system]
---

# Advancement Triggers

`data/kandy/advancement/` · hit, hurt, kill, using, recipe unlocks

Datapacks can't listen for events directly, so the pack uses advancements as event hooks. Each one has a criterion (`player_hurt_entity`, `entity_hurt_player`, `player_killed_entity`, `using_item`, `consume_item`, ...) and a reward function. The reward function **revokes the advancement first**, so it can fire again.

| Folder | Fires on |
|---|---|
| `hit/` | relic melee/ranged hits (World Breaker, Tempest, Eclipse, Lifebloom) |
| `sin/<sin>/` | each sin's hit, hurt, kill, using, eat... |
| `sin/unlock/` | [[Hidden Sin Unlocks]] |
| trinket folders | Molten Core retaliate, Slayer's Tally hit/kill, Angler's catch, Sheaf bred... |
| `recipes/` | 37 recipe unlocks: picking up a key material unlocks a Core recipe ([[Crafting and Cores]]) |

[[Load and Tick]] revokes every hit/hurt/kill advancement on load, because one that stays granted (its reward failed) would disable that weapon for good.

Victims are found with [[Hit Detection]].

---
Back to [[Home]] · [[System Map.canvas]]
