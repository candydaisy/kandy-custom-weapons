---
type: improvement
area: Bug
priority: Medium
effort: Small
status: Done
system: "[[Sin of Greed]]"
tags: [kandy, improvement]
---

# Greed Pilfer reads the wrong weapon's tier

## Problem
`sin/greed/weapon/hit.mcfunction` calls `sin/tier` and then uses `kandy.wt` for Pilfer ("2 levels from tier 2"). `sin/tier` returns the tier of **whatever sin weapon is in the main hand**, else the offhand.

Trigger: fire the Chainwarden Arbalest from the **offhand** while holding another tier 2+ sin weapon (say a tier 3 Pyroclast Cleaver) in the main hand. A tier 1 arbalest then Pilfers 2 levels. The opposite happens too: a tier 3 arbalest in the offhand with a tier 1 sin weapon in the main hand Pilfers only 1.

Deeds are safe: they are gated on `kandy.greed.w` (main hand) and `sin/deed` picks the slot by `sin:"greed"`.

## Suggested fix
Give `sin/tier` the sin, like `sin/deed`: `function kandy:sin/tier {sin:"greed"}` and match `custom_data~{sin:"$(sin)",type:"weapon",tier:N}` in each hand. Only callers that might hold the weapon in the offhand (Greed, Sloth) need it, but one version for all is simpler.

Related: [[Tiers and Deeds]] · [[Chainwarden Arbalest]]

---
Back to [[Improvements]]

## Fixed (2026-12-01)
`hit.mcfunction` now reads the arbalest's own tier (offhand, then main hand wins) instead of calling `sin/tier`. That also fixes the Tether length (6s from tier 2) and the tier 3 chain in `active`, which reuse the same score. Kill and Reel deeds were never affected: they require the arbalest in the main hand.
