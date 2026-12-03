---
type: improvement
area: Performance
priority: Medium
effort: Medium
status: In progress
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
4. Narrow the pre-check. Right now it is `*[custom_data]`, so any item with custom data, including other data packs' items, sends the player through the full scan. Give every pack item one shared key (e.g. `kandy:1b` in its `custom_data`, added by the give functions, forge recipes and the retier/migrate step) and pre-check `*[custom_data~{kandy:1b}]` instead. Do it together with fix 3, since old items without the key would otherwise stop being detected.

Measure before and after with `/tick query` or `/perf`.

## Done so far (2026-12-03)
Fixes 1 to 4. `holders`, `sin/holders` and `virtue/holders` each run `execute as @a ... run function <file>_player` once, and the item checks live in `holders_player`, `sin/holders_player` and `virtue/holders_player` as plain `execute if items entity @s ...` lines.

- **Fix 4:** every give function, recipe result and `set_custom_data` modifier (retier, stamp, deeds) adds `kandy:1b`. The `_player` call only happens if the player carries `*[custom_data~{kandy:1b}]` in `container.*` or the offhand, so other data packs' items no longer trigger the scan.
- **Fix 3:** the 74 legacy `ability:`/`charm:` lines are gone (174 → 100 checks), along with the per-weapon "first time held" migrations in the weapon `tick` files. Instead, `holders` runs two gate checks per player for pack items without `kandy:1b`. A player who has one runs `migrate/player` → `migrate/slot` on all 37 slots, which converts old keys to sin/virtue data as tier 1 and adds `kandy:1b`. After that the gate never matches again for that item.

Still to do: measure with `/tick query` or `/perf`. Old items in chests are migrated only when someone picks them up, so the gate lines (`holders`, lines 16 and 17) should stay. Legacy `ability:` checks in advancements and in the Greed, Envy, Chastity and Diligence hit/arrow functions still match migrated items, which keep their old key. They are harmless and can be dropped later.

Related: [[Sin Core]] · [[Virtue Core]] · [[Load and Tick]]

---
Back to [[Improvements]]
