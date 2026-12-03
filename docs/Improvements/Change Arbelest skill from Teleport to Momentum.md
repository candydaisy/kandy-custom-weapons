---
type: improvement
area: Design
priority: Low
effort: Medium
status: In progress
system: "[[Sin of Greed]]"
tags:
  - kandy
  - weapon
---
# Change Arbelest skill from Teleport to Momentum

Related: [[Sin of Greed]] · [[Chainwarden Arbalest]]

## Problem
Grapple and Reel moved things with `tp` steps (0.5–0.6 blocks at a time, over up to 15 ticks). You stopped dead on arrival, with no arc and no carry-over.

## Change
- **Grapple:** one launch at your bolt with real momentum. The arbalest must be in a hand.
- **Reel:** decided by health instead of the old `#kandy:heavy` list (now deleted). A creature with less health than you gets its `Motion` set and is thrown at you. Otherwise you are flung at it. Players are never thrown, because a command can't set a player's momentum, so against a player you always fly at them. The Reel is now instant: it counts, applies Compound Interest and releases the Tether at once.
- **How a player gets momentum:** commands can't write player `Motion`, so the hidden enchantment `kandy:chain_momentum` (added to the held arbalest on first use; it shows in the tooltip) runs vanilla `apply_impulse` in its `minecraft:tick` effect. `fling` turns you toward the target with `rotate` and sets `cw_fling` 1–4 by distance (impulse 1.5 / 2.25 / 3.0 / 3.75). Your player update applies the impulse that same tick, and `tick` resets the score the next tick. Right after the impulse, the enchantment runs `fling_restore`, which turns your view back to where you were looking (yaw and pitch saved in `cw_yaw` and `cw_pitch`). `rotate` changes only the view, not your momentum, so the turn and the turn back happen in the same tick and you shouldn't see a snap.
- Removed: `grapple_tick`, `grapple_end`, `pull_self`, `reel_step`, `reel_self`, `reel_mob`, and the `cw_reel` and `cw_grp` scores. Added: `fling`, `fling_end`, `fling_restore`, `fling_look`, `reel`, `yank`, and the `cw_fling`, `cw_yaw` and `cw_pitch` scores.

## To test
- `/reload`, then check `logs/latest.log` for errors in the enchantment and the `fling_end` item modifier.
- Tune the distance buckets, aim lift and yank scale (`0.0014` per centiblock) in game.
- Check that the view no longer visibly snaps on launch (at most a one-frame flicker).

---
Back to [[Improvements]]
