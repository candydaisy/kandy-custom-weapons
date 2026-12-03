---
type: system
side: server
module: recipe/
lines: 0
source_path: "data/kandy/recipe"
tags: [kandy, system]
---

# Crafting and Cores

`data/kandy/recipe/` (82 recipes) · `data/kandy/advancement/recipes/` (37 unlocks)

Every item is made in two steps:
1. **Craft a Core** at a crafting table: 1 center item, 4 on the sides, 4 in the corners. The recipe shows in the recipe book once you pick up its key material (an advancement in `advancement/recipes/` runs `recipe give`).
2. **Forge** at a smithing table: Core in the template slot, the plain weapon or base item in the base slot, the extra item in the addition slot.

The forged item keeps its enchantments but can't go in an anvil, so **enchant first, then forge**.

A forged charm is a `minecraft:recovery_compass` re-skinned with `item_model` to look like its base item, so no crafting or brewing recipe can use it up. Watcher's Lens stays a spyglass, because zooming is part of how it works. Charms forged before this change keep their old base item: [[Charms can be crafted away]].

Hidden sin recipes are only granted by [[Hidden Sin Unlocks]].

Each item's core recipe and forge ingredients are on its note: [[Weapons.base]] · [[Charms.base]].

---
Back to [[Home]] · [[Main Flow.canvas]]
