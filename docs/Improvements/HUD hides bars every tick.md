---
type: improvement
area: Performance
priority: Low
effort: Small
status: Done
system: "[[HUD Boss Bars]]"
tags: [kandy, improvement]
---

# HUD hides bars every tick

## Problem
`hud/player` calls all 33 `hud/w/<item>` functions for every player every tick. When the player doesn't have the item, each still runs `bossbar set kandy:hud_<id>_<skill> visible false` through a macro. That's dozens of macro calls per player per tick, even for players with no pack items.

## Suggested fix
At the top of each `w/` file: `execute unless entity @s[tag=kandy.inv.<item>] unless entity @s[tag=kandy.main.<item>] run return run ...hide once...`, or keep a per-player "was visible" score and only send `visible false` when it changes.

## Done
Each bar now has a per-player tag `kandy.hud.<skill>`. A `w/` file adds the tag while the bar shows, and calls `hud/hide` only when the tag is there and the bar should go. `hud/hide` removes the tag and hides the bar once (through `hud/hide_bar`). No `w/` file has a macro line any more, so the 33 per-tick calls are plain functions and `hud/player` calls them without `with storage`. Only the bar painters in `b/` (which run while a bar shows) and the one-time hide are macros.

The dead Reaper's Knuckle bar (`rpr_soul`) is hidden once per player (tag `kandy.hud.rpr_hid`) instead of every tick.

Related: [[Item Detection]]

---
Back to [[Improvements]]
