---
type: improvement
area: Docs
priority: Low
effort: Small
status: Done
system: "[[Menu and Give Commands]]"
tags:
  - kandy
  - improvement
---

# README item count is off by one

## Problem
README says `/function kandy:give_all` gives "every weapon and charm at once (36 items)". `give_all.mcfunction` has 37 `give` calls: 5 relics + 7 sin weapons + 7 sin charms + 18 trinkets.

## Suggested fix
Change "36" to "37" in README's Crafting section.

---
Back to [[Improvements]]
