---
type: weapon
category: Sin
sin: "Lust"
virtue: ""
base_item: "netherite sword"
command: "kandy:sin/lust/weapon/give"
source_path: "data/kandy/function/sin/lust/weapon"
files: 25
lines: 191
tags: [kandy, weapon, sin]
---

# Blood Pact Blade

`data/kandy/function/sin/lust/weapon/` · **25 functions, 191 lines** · give: `/function kandy:sin/lust/weapon/give`

**Sin item** of [[Sin of Lust]]. Base item: netherite sword.

## What it does

10 attack damage (+2 over netherite). Charged hits grant brief Absorption (it comes back only after the last dose wears off). Carrying it at low health grants Strength I (≤4 hearts) but brings Slowness (≤5 hearts) and Darkness (≤3). At 2 hearts or less it bleeds you 1 HP per second while held, but the blade drinks too: each charged hit while bleeding heals 2 hearts. Desire, Embrace and its knockback are on [[Sin of Lust]]. The old "Blood Pact – HP" boss bar is removed; only the Desire and Embrace bars show.

- **Core:** Blood Core
- **Core recipe:** Wither Skeleton Skull center, 4 Redstone Blocks on the sides, 4 Nether Wart in the corners
- **Unlocks when you get:** Wither Skeleton Skull
- **Forge with:** Netherite Sword + Golden Apple

## How it is wired

- Detected each tick by [[Sin Core]] (`sin/holders`).
- Recharging skills show on the [[HUD Boss Bars]].
- Crafted through [[Crafting and Cores]].

---
Back to [[Home]] · [[Weapons.base]] · [[Sin Core]]
