---
type: system
side: server
module: sin/tier, sin/deed
lines: 25
source_path: "data/kandy/function/sin/deed.mcfunction"
tags: [kandy, system]
---

# Tiers and Deeds

`sin/tier.mcfunction` (6 lines) · `sin/deed.mcfunction` (18) · `sin/set_deeds.mcfunction` (2) · each `sin/<sin>/weapon/retier.mcfunction`

Sin weapons grow stronger by indulging their sin. Progress is stored **on the item** (`custom_data.tier`, `custom_data.deeds`), so it travels with the weapon, not the player.

## `sin/tier`
Sets `kandy.wt` to the tier of the sin weapon in the main hand, else the offhand. Pre-revamp items are migrated to tier 1 the first tick they are carried ([[Item Detection]]). Virtue weapons (`realm:"virtue"`) are skipped.

## `sin/deed {sin, need, what, name, color}`
1. Picks the slot: main hand, or offhand when that's where this sin's weapon is (shields, crossbows).
2. Reads the item's `deeds` through `util/held` (26.3 doesn't save `SelectedItem`, see [[Hit Detection]]).
3. Adds 1. At `need` it calls `sin/<sin>/weapon/retier {tier:N+1}`, which rewrites `custom_data` and lore and resets deeds to 0.
4. Otherwise writes the new count back with `set_deeds` and shows "Wrath deepens: 4/10 Overdrives" on the action bar.

## Thresholds (from the sin notes)

| Sin | Tier 2 after | Tier 3 after |
|---|---|---|
| [[Sin of Wrath]] | 10 Overdrives | 30 kills during Overdrive |
| [[Sin of Pride]] | 15 Dives that hit | 10 Dive kills |
| [[Sin of Greed]] | 15 Reels | 25 kills on Tethered creatures |
| [[Sin of Lust]] | 10 Embraces that land | 15 kills while bleeding |
| [[Sin of Envy]] | 20 hits on locked target | 10 kills on it |
| [[Sin of Gluttony]] | 15 Devours | 25 kills by echoes or Devour |
| [[Sin of Sloth]] | 15 Parries | 10 full-Pressure Surges that hit |
| [[Sin of Melancholy]] | 20 Shatters | 15 kills alone |
| [[Sin of Vanity]] | 15 Rewinds | 25 kills while Flawless |

Operators: `/function kandy:sin/<sin>/weapon/give_tier {tier:3}`.

> [!warning] `sin/tier` reads *any* sin weapon in the main hand, so a caller whose weapon may be in the offhand must read its own tier. Greed's bolt hit does this since [[Greed Pilfer reads the wrong weapon's tier]]; Sloth keeps its own `bulw_t`.

---
Back to [[Home]] · [[Sin Core]]
