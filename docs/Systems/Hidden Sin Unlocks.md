---
type: system
side: server
module: sin/unlock
lines: 34
source_path: "data/kandy/function/sin/unlock"
tags: [kandy, system]
---

# Hidden Sin Unlocks

`sin/unlock/melancholy.mcfunction` · `sin/unlock/vanity.mcfunction` · advancements `kandy:sin/unlock/*`

Melancholy and Vanity are hidden "forgotten twins". Their Core and forge recipes are not unlocked by picking up a material; a ritual grants them with `recipe give`. They are also left out of `give_all` (the menu still has them).

## Melancholy (Sloth's twin)
Advancement: a music disc goes into a jukebox. The function checks, in order:
1. Carrying a working Sloth charm (`kandy.sloth.c`).
2. Night (`kandy:moonlit_pendant_night` predicate).
3. Standing in a `#kandy:snowy` biome.
4. No other player within 32 blocks.
5. Not already unlocked (`kandy.melancholy_known`).

Then it gives `frostveil_core`, `frostveil`, `moonlit_pendant_core`, `moonlit_pendant`. (The disc itself, "11", is checked by the advancement.)

## Vanity (Pride's twin)
Advancement: kill a hostile mob. With a Pride charm carried, `kandy.vain` goes up by 1 (action bar shows it from 5). Any damage taken resets it to 0 (`sin/vanity/weapon/hurt`, on `entity_hurt_player`). At 10 it gives `chronos_core`, `chronos`, `prism_mirror_core`, `prism_mirror`.

Related: [[Sin of Melancholy]] · [[Sin of Vanity]] · [[Crafting and Cores]] · [[Uninstall leaves unlock tags]]

---
Back to [[Home]] · [[Sin Core]]
