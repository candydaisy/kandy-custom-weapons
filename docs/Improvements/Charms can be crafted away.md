---
type: improvement
area: Design
priority: Low
effort: Medium
status: Todo
system: "[[Crafting and Cores]]"
tags: [kandy, improvement]
---

# Charms can be crafted away

## Problem
Charms are their base item underneath (feather, ghast tear, rabbit's foot...). README warns that putting one in a crafting grid or brewing stand uses it up like the plain item. A player who forgets loses a forged charm.

## Suggested fix
Pick base items that have no crafting or brewing use and re-skin them with the `item_model` component so they still look the same. Existing charms keep working through their `custom_data`, so this only changes new forges.

Related: [[Charms.base]]

---
Back to [[Improvements]]
