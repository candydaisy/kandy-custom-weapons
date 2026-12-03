---
type: system
side: server
module: hud/
lines: 1024
source_path: "data/kandy/function/hud"
tags: [kandy, system]
---

# HUD Boss Bars

`data/kandy/function/hud/` · **88 functions, 1024 lines** (`b/` 45 bar painters, `w/` 33 per-item visibility checks)

Each skill has its own boss bar that only its owner sees. Bars are named `kandy:hud_<id>_<skill>`, where `<id>` is the player's `hud_id` score.

- **setup:** `hud_id`, `hud_v` and constants (`#20`, `#10`, `#6`, `#5`, `#4`, `#3`). Also deletes the single bar each player had in the older HUD version.
- **tick:** gives new players a `hud_id` (from `#next`), then runs `hud/player` for everyone.
- **player:** stores the id in `storage kandy:hud` and calls every `hud/w/<item>`.
- **w/<item>:** a bar is visible if the item is in the main hand (`kandy.main.*`), or carried (`kandy.inv.*`) *and* recharging. While a bar shows, the player has the tag `kandy.hud.<skill>`; when it should go and the tag is there, `hud/hide` removes the tag and hides the bar once (`hud/hide_bar`). `w/` files have no macro lines, so they stay cheap for players with no pack items.
- **b/<skill>:** fills the bar from the cooldown score (`cd` / `cdmax`).

Charms show a bar only while recharging (Berserker's Frenzy also while it lasts). The Abyssal Bulwark counts as held in either hand.

Reads tags from [[Item Detection]] and [[Sin Core]]. Removed by [[Uninstall]].

> [!note] Bars are hidden once when they stop showing, not every tick: see [[HUD hides bars every tick]].

---
Back to [[Home]] · [[System Map.canvas]]
