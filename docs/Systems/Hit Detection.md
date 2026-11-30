---
type: system
side: server
module: util/
lines: 13
source_path: "data/kandy/function/util"
tags: [kandy, system]
---

# Hit Detection

`data/kandy/function/util/` · **4 functions, 13 lines**

Small helpers that work around what commands can't see directly.

- **`tag_victims`** (run from hit rewards): tags the player `kandy.attacker`, then every entity within 12 blocks with `HurtTime:10s` whose attacker is that player gets `kandy.victim`. Greed's bolt hit uses the same trick within 64 blocks.
- **`hurt_by_attacker`:** `execute on attacker if entity @s[tag=kandy.attacker]`.
- **`held` / `held_copy`:** copy the main-hand item into `storage kandy:held item`. 26.3 doesn't save `SelectedItem` for players, so it reads `SelectedItemSlot` and finds that slot in `Inventory` with a macro.

Used by [[Tiers and Deeds]] (reading deeds off the item) and most weapons' hit functions. Called from [[Advancement Triggers]].

---
Back to [[Home]]
