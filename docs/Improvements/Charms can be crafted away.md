---
type: improvement
area: Design
priority: Low
effort: Medium
status: Done
system: "[[Crafting and Cores]]"
tags: [kandy, improvement]
---

# Charms can be crafted away

## Problem
Charms are their base item underneath (feather, ghast tear, rabbit's foot...). README warns that putting one in a crafting grid or brewing stand uses it up like the plain item. A player who forgets loses a forged charm.

## Suggested fix
Pick base items that have no crafting or brewing use and re-skin them with the `item_model` component so they still look the same. Existing charms keep working through their `custom_data`, so this only changes new forges.

## Done
New charms (the give functions and the smithing forge results) are `minecraft:recovery_compass` with `item_model` set to the old base item. No vanilla recipe uses a recovery compass, and the compass does nothing when right-clicked. Detection only reads `custom_data`, so old and new charms both work.

Watcher's Lens stays a spyglass: its zoom is part of how it works (`advancement/sin/envy/scope.json`), and spyglasses have no crafting use. Charms forged before the change keep their old base item until they are forged again.

Related: [[Charms.base]]

---
Back to [[Improvements]]
