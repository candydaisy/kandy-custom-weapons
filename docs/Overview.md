---
type: overview
updated: 2026-12-01
tags: [kandy, overview]
---

# Overview

## The main idea
**Kandy Custom Weapons** is a Minecraft Java data pack (26.1–26.3, pack format 101–121) that adds 14 forged weapons and 27 charms, built around the **Seven Deadly Sins**. Each sin pairs a powerful weapon with a charm; together they give a set bonus, and every sin item carries a real drawback. Sin weapons grow through three tiers by *indulging* their sin. Two more sins (Melancholy, Vanity) are hidden behind rituals. Beside them stand the **Seven Heavenly Virtues**: weapons and charms with a discipline instead of a drawback, which never quarrel and can cancel ("atone") a sin's drawback for a tax.

It is pure vanilla commands: `.mcfunction`, advancements as event hooks, predicates, recipes, damage types and one hidden enchantment (`kandy:chain_momentum`, for player momentum). No mods, no resource pack required.

## Main flow
See [[Main Flow.canvas]].
1. Install and `/reload`; [[Load and Tick]] sets everything up.
2. Pick up a key material; a Core recipe unlocks ([[Crafting and Cores]]).
3. Craft the Core, then forge it onto a plain weapon or base item at a smithing table.
4. Hold or carry it; [[Item Detection]] and [[Sin Core]] tag you each tick, and the item's own tick runs its abilities. Cooldowns show as [[HUD Boss Bars]].
5. Commit to one sin: weapon + charm = set bonus; two sins' charms quarrel ([[Quarrel and Atonement]]).
6. Do the sin's deeds to reach tier 2 and 3 ([[Tiers and Deeds]]).
7. Find the hidden sins ([[Hidden Sin Unlocks]]).

## Key numbers

| | |
|---|---|
| Weapons | 14: 9 sin weapons, 5 virtue weapons ([[Weapons.base]]) |
| Charms | 27: 9 sin charms, 7 virtue charms, 11 trinkets ([[Charms.base]]) |
| Sins | 9: 7 + 2 hidden ([[Sins.base]]) |
| Tiers per sin weapon | 3 |
| Functions | 756 `.mcfunction` files; `sin/` is 299+ files / 3,337+ lines, `virtue/` is 217 files / 2,275 lines |
| Recipes | 82 (Cores + forges), 37 recipe-unlock advancements |
| `give_all` | 37 items (hidden sins excluded) |
| Item checks per tick | 100 `if items` lines in `*holders_player`, run only for players carrying a pack item (`kandy:1b`) |

## What works well
- **One shared sin core.** Cooldowns, tiers, deeds and actives all go through `sin/active`, `sin/tier`, `sin/deed`; each sin only writes its own mechanics. The virtues copy the same shape.
- **Progress lives on the item**, so a tier 3 weapon can be traded or stored.
- **Backwards compatible.** Pre-revamp items (old `ability:`/`charm:` keys) and items made before the shared `kandy:1b` key are migrated once, the first tick a player carries them (`migrate/player`).
- **26.3-aware.** Works around `SelectedItem` no longer being saved ([[Hit Detection]]), revokes stuck advancements and clears stale storage on load.
- **Careful docs in code:** almost every function opens with a comment saying when it runs and why.

## Where it falls short
- Per-tick cost grows with every item: [[Per-tick item detection cost]] ([[HUD hides bars every tick]] is fixed).
- The virtues are built but untested in-game; several mechanics are vanilla-limited approximations ([[Virtue Core]]).
- Full list: [[Improvements]].

---
Back to [[Home]]
