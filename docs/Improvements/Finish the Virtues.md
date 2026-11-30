---
type: improvement
area: Feature
priority: High
effort: Large
status: In progress
system: "[[Virtue Core]]"
tags: [kandy, improvement]
---

# Finish the Virtues

## Status
Phase 1 (the core) is in: scoreboards, holders, tier, deed, active, and atonement tags in `sin/holders`. Design approved in [[Seven Virtues (design)]].

## What's left
- Per virtue: move the relic/charm folder into `virtue/<virtue>/`, add the new mechanics, the atonement gate (each sin drawback checks `kandy.atonement.<sin>`) and its tax, recipes, HUD bars, menu entries.
- New items: Ascetic's Rosary (Temperance), Humble Stone (replacing [[Predator's Fang]] for Humility).
- Until then, nothing reads `kandy.atonement.*`, and the relics and trinkets run their old code beside the new tags.

Related: [[Quarrel and Atonement]] · [[Virtue Core]]

---
Back to [[Improvements]]
