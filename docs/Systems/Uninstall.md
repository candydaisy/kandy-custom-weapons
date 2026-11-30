---
type: system
side: server
module: uninstall
lines: 62
source_path: "data/kandy/function/uninstall.mcfunction"
tags: [kandy, system]
---

# Uninstall

`uninstall.mcfunction` · **62 lines**

`/function kandy:uninstall`, then `/datapack disable` the pack. Calls every system's and item's `uninstall`, which remove their scoreboards, boss bars ([[HUD Boss Bars]]), team objectives ([[Teams]]), sin and virtue objectives ([[Sin Core]], [[Virtue Core]]).

> [!note] It doesn't remove the `kandy.melancholy_known` / `kandy.vanity_known` player tags: [[Uninstall leaves unlock tags]].

---
Back to [[Home]] · [[Load and Tick]]
