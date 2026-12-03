---
type: moc
tags: [kandy, changelog]
---

# Changelog

- 2026-12-01: Vault created: 14 system notes, 9 sins, 14 weapons, 27 charms, 7 improvements, 3 canvases, 5 bases → [[Home]]
- 2026-12-01: Moved the design docs from `Ideas/` into the vault (`docs/Ideas/`); README and unused/README paths updated → [[Ideas Index]]
- 2026-12-01: Canvas file paths now start with `docs/` (the repo root is the opened vault); every edge has fromSide/toSide; graph colors moved to the root vault → [[System Map.canvas]]
- 2026-12-01: Organized the design docs into `Ideas/Sets`, `Relics`, `Trinkets`, `Superseded` with readable titles, frontmatter, wikilinks to item notes and back, and [[Ideas.base]] → [[Ideas Index]]
- 2026-12-01: Organized the design docs into `Ideas/Sets`, `Relics`, `Trinkets`, `Superseded` with readable titles, frontmatter, wikilinks to item notes and back, and [[Ideas.base]] → [[Ideas Index]]
- 2026-12-01: Fixed Greed's bolt hit reading another weapon's tier (Pilfer, Tether length, tier 3 chain) → [[Greed Pilfer reads the wrong weapon's tier]]
- 2026-12-01: Finished the Seven Virtues: atonement and taxes on all nine sins, all seven virtues moved to `virtue/<virtue>/` with new mechanics, Predator's Fang → [[Humble Stone]], Reaper's Knuckle → [[Ascetic's Rosary]], menu and README Virtues section → [[Virtue Core]]
- 2026-12-01: System notes caught up with the virtues (Item Detection, Load and Tick, Menu and Give Commands, Teams, Sin Core), Main Flow step 9; README item count is now right → [[Virtue Core]]
- 2026-12-03: Fix the craft away [[Charms can be crafted away]]
- 2026-12-03: HUD hides each bar once when it stops showing instead of every tick; `w/` files are no longer macros → [[HUD hides bars every tick]]
- 2026-12-03: Item detection runs once per player and skips players with no custom item (`*holders_player`) → [[Per-tick item detection cost]]
- 2026-12-03: Every pack item carries `kandy:1b`; holders pre-check narrowed to it; legacy-key lines dropped and old items migrated once (`migrate/player`) → [[Per-tick item detection cost]]
- 2026-12-03: Chainwarden Arbalest Grapple and Reel fling with real momentum via the `kandy:chain_momentum` enchantment (`apply_impulse` 1.5 / 2.25 / 3.0 / 3.75); Reel yanks creatures with less health than you, otherwise flings you; `#kandy:heavy` and the tp-step functions removed → [[Change Arbelest skill from Teleport to Momentum]]
- 2026-12-03: Arbalest fling restores your view in the same tick (`fling_restore`), so launching no longer snaps the camera → [[Change Arbelest skill from Teleport to Momentum]]
- 2026-12-03: Blood Pact Blade: Desire judged by speed (walk counts at 25+ cm/tick, 0.5s no-drain after a charged hit), Embrace throws targets via the `kandy:lust_embrace` explosion (×2 / ×3 / ×4 by Desire), Blood Pact HP boss bar removed → [[Lust Desire breaks on hit and Embrace knockback]]
- 2026-12-03: Oathbound Warhorn Gift of Might is now Strength III + Speed III (was II) at every tier → [[Oathbound Warhorn]]
- 2026-12-03: Lifebloom Staff from the menu / `give` now carries the crafted staff's `consumable`, `use_effects` and attack modifiers, so right-click (Pulse/Sanctuary) and Healer's Oath hits fire → [[Lifebloom Staff]]
