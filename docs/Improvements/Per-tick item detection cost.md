---
type: improvement
area: Performance
priority: Medium
effort: Medium
status: Todo
system: "[[Item Detection]]"
tags: [kandy, improvement]
---

# Per-tick item detection cost

## Problem
Every tick, `holders.mcfunction`, `sin/holders` and `virtue/holders` run **205** separate `execute as @a if items entity @s ...` lines. Each one loops over all players and scans their inventory. Every sin and virtue item is checked twice (new `sin:`/`virtue:` key and the pre-revamp `ability:`/`charm:` key), and many items three times (main hand, `container.*`, offhand).

At 20 ticks/s that's ~4,100 inventory scans per player per second, before any item does anything.

## Suggested fix
1. Run one `execute as @a run function kandy:holders/player` and do the `if items` checks inside, so the selector runs once.
2. Skip a whole block when the player carries nothing from it, e.g. `execute unless items entity @s container.* *[custom_data~{sin:...}] ...` using a broad `custom_data~{type:"charm"}` pre-check.
3. Migrate old items once (the retier functions already add the new keys) and drop the legacy-key lines after a release or two.

Measure before and after with `/tick query` or `/perf`.

Related: [[Sin Core]] · [[Virtue Core]] · [[Load and Tick]]

---
Back to [[Improvements]]
