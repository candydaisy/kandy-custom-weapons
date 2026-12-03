---
type: improvement
area: Design
priority: Medium
effort: Small
status: In progress
system: "[[Sin of Lust]]"
tags:
  - kandy
  - weapon
---
# Lust Desire breaks on hit and Embrace knockback

Related: [[Sin of Lust]] · [[Blood Pact Blade]] · [[HUD Boss Bars]]

## Problem
- **Desire breaks when you hit.** Desire *is* the `sprint` score (`minecraft.sprint_one_cm`), minus 11 a tick. A sprint-hit clears the vanilla sprint flag and slows you to 60% for that tick, so the server counts you as walking. Desire stops building and drains, and chasing and fighting (the weapon's whole job) keeps emptying it.
- **Embrace barely moves the target.** It is a plain 4-damage `damage`, so the target only gets vanilla's small knockback.
- **Too many boss bars.** The "Blood Pact – HP" bar repeats the health bar you already have.

## Approaches
- **Running.** Chosen: **speed from the movement stats** (`walk_one_cm` + `sprint_one_cm` per tick), so it reads no player NBT. Rejected: diffing `Pos` every tick (NBT read per player per tick, the cost [[Per-tick item detection cost]] just removed). Also considered: a pure grace window, or counting all walking (too easy to keep full).
- **Knockback.** Chosen: a **vanilla explosion with no damage and no block interaction**, run from a hidden enchantment on the blade (the same trick as Greed's `kandy:chain_momentum`). This is the user's pick C, but the enchantment's `explode` effect replaces the wind charge: it leaves doors and levers alone, and because it is a real explosion push, one mechanism moves both players and mobs. The explosion skips its own source, so the wielder isn't pushed. Rejected: levitation/slowness for players (fake), setting mob `Motion` separately (a second code path that the explosion makes unnecessary).

## Change
- **Running (A).** New score `lust_walk` (`minecraft.walk_one_cm`). Each tick, a blade carrier's distance is (sprint gained this tick) + `lust_walk`. If that is 25+ cm (above plain walking's ~21.6 and Hare's Foot walking's ~23.8; a sprint is ~28), the walked part is added to Desire too, so it counts as running whatever the sprint flag says. `lust_walk` resets every tick. For **10 ticks after a charged hit** (`blood_hit`), Desire doesn't drain and walked distance counts at any speed, which covers the 60% slowdown. Taking a hit still costs 250.
- **Embrace knockback (C), scaled by Desire.** `active` reads Desire *before* paying the 500 cost and sets `lust_kb` 1 / 2 / 3 at 500+ / 750+ / 1000. `embrace` adds the hidden enchantment `kandy:lust_embrace` to the held blade (first use) and sets `lust_kb`. The enchantment's `minecraft:tick` effect, gated on `lust_kb`, runs `explode` at the wielder (no `damage_type`, `block_interaction: none`, radius 2, so it reaches about 4 blocks with falloff) with knockback multiplier 2 / 3 / 4. `attribute_to_user` makes you the explosion's source, which vanilla leaves out of the push (checked in the 26.3 jar). The enchantment shows in the tooltip, like Chain Momentum. The blade's `tick` resets `lust_kb` next tick. Everything within the radius is shoved away from you, not only the target.
- **Boss bar.** `hud/b/bloodhp` is deleted. `hud/w/bloodpact` is now one line that hides the bar for anyone who still has it up (a `shortcut:` to delete later). `hud/remove_one`'s `bloodhp` line stays. Desire and Embrace bars stay.

## Left to the builder
- Exact knockback multipliers and radius (start near the mace's Wind Burst values and tune in game).
- The 25 cm threshold and 10-tick grace are starting numbers.
- Known limit: Speed effects count. Walking with Desire's own Speed I (~26 cm) keeps a full meter full.

## To test
- `/reload`, then check `logs/latest.log` for errors in `kandy:lust_embrace`.
- Sprint-hit a mob repeatedly: Desire should keep climbing.
- Embrace a mob and a player at 500, 750 and 1000 Desire: three clearly different launches, no doors flipped, wielder not pushed.
- Only the Desire and Embrace bars show while holding the blade.

---
Back to [[Improvements]] · [[Home]]
