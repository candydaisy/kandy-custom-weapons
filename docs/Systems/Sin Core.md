---
type: system
side: server
module: sin/
lines: 422
source_path: "data/kandy/function/sin"
tags: [kandy, system]
---

# Sin Core

`sin/setup, tick, holders, active, tier, deed, set_deeds` + `sin/unlock/` · **422 lines** in the core files

The shared engine all nine sins plug into. Each sin lives in `sin/<sin>/weapon/` and `sin/<sin>/charm/` and only adds its own mechanics.

## Setup (`sin/setup`)
- One cooldown pair per sin: `kandy.cd.<sin>` (ticks left) and `kandy.cdmax.<sin>` (full length, for the boss bar). Charm cooldowns `kandy.ccd.wrath`, `kandy.ccd.pride`.
- `kandy.wt` (weapon tier), `kandy.deed` (deed count), `kandy.n` (sin charms carried), `kandy.vain` (Vanity unlock streak).
- Removes the old shared `kandy.cd`/`kandy.ccd` objectives from before per-sin cooldowns.

## Holders (`sin/holders`)
Per sin, tags `kandy.<sin>.w` (main hand), `.wi` (carried), `.c` (charm carried), `.set` (both). Two exceptions:
- **Sloth**: the Bulwark counts as held in *either* hand.
- **Greed**: the set bonus counts the arbalest in either hand (crossbows are often offhand).
- `.t3` tags for Greed and Melancholy: carrying a tier 3 weapon deepens the charm's curse.

Each check uses the `sin:"<sin>",type:"weapon"` (or `"charm"`) key. Pre-revamp items with only an `ability:"..."`/`charm:"..."` key are migrated to it once, as tier 1, by `migrate/slot` (see [[Item Detection]]).

The checks live in `sin/holders_player`, run once per player who carries a pack item (`custom_data~{kandy:1b}`).

Then it runs the quarrel and atonement: see [[Quarrel and Atonement]].

## Tick (`sin/tick`)
Calls `sin/holders`, every sin's weapon and charm tick, then counts every cooldown down by 1.

## Active (`sin/active {sin:"wrath"}`)
Every sin weapon's active ability goes through here: it fails if the player is `kandy.sealed` (inside a Collapsing Singularity, [[Eclipse Longbow]]) or `kandy.cd.<sin>` is above 0, else runs `sin/<sin>/weapon/active`, which sets the cooldown. Separate cooldowns mean one sin never blocks another.

Tiers and deed progress: [[Tiers and Deeds]]. Hidden sins: [[Hidden Sin Unlocks]].

Design: [[Seven Sins (design)]] · Related: [[Sins.base]] · [[Sin Map.canvas]] · [[Virtue Core]]

---
Back to [[Home]] · [[System Map.canvas]]
