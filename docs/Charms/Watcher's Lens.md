---
type: charm
category: Sin
sin: "Envy"
virtue_planned: ""
base_item: "charm"
command: "kandy:sin/envy/charm/give"
source_path: "data/kandy/function/sin/envy/charm"
files: 16
lines: 108
tags: [kandy, charm, sin]
---

# Watcher's Lens

`data/kandy/function/sin/envy/charm/` · **16 functions, 108 lines** · give: `/function kandy:sin/envy/charm/give`

**Sin item** of [[Sin of Envy]]. Base item: charm.

Design doc: [[Watcher's Lens (design)]] (original, before the sin rework)

## What it does

Mobs targeting you within 16 blocks glow. Scope a creature for 1s to Mark it for 10s: Glowing, Weakness I, and +2 damage from your hits (20s cooldown). Downside: marking makes you glow for 3s.

- **Core recipe (center / sides / corners):** Ender Eye / Amethyst Shards / Glass Panes
- **Unlocks when you:** Get a Spyglass or kill an Enderman
- **Forge with:** Spyglass + Phantom Membrane

## How it is wired

- Detected each tick by [[Sin Core]] (`sin/holders`).
- Recharging skills show on the [[HUD Boss Bars]].
- Crafted through [[Crafting and Cores]].

---
Back to [[Home]] · [[Charms.base]] · [[Sin Core]]
