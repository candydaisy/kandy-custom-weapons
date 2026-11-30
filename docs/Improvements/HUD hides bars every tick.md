---
type: improvement
area: Performance
priority: Low
effort: Small
status: Todo
system: "[[HUD Boss Bars]]"
tags: [kandy, improvement]
---

# HUD hides bars every tick

## Problem
`hud/player` calls all 33 `hud/w/<item>` functions for every player every tick. When the player doesn't have the item, each still runs `bossbar set kandy:hud_<id>_<skill> visible false` through a macro. That's dozens of macro calls per player per tick, even for players with no pack items.

## Suggested fix
At the top of each `w/` file: `execute unless entity @s[tag=kandy.inv.<item>] unless entity @s[tag=kandy.main.<item>] run return run ...hide once...`, or keep a per-player "was visible" score and only send `visible false` when it changes.

Related: [[Item Detection]]

---
Back to [[Improvements]]
