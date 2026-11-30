---
name: minecraft-mcfunction-models
description: >-
  Provides authoring rules, syntax standards, and best practices for .mcfunction files
  (commands, function macros, /return control flow, tags) and Minecraft models
  (modern 26.3 / 1.21.4+ Items Model Definitions and raw 3D JSON models) based on the Official Minecraft Wiki.
  Use when creating, editing, debugging, or converting datapack functions and resource pack models.
---

# Minecraft 26.3 `.mcfunction` & Model Authoring Skill

This skill provides comprehensive standards, syntax guides, and runbooks for developing **`.mcfunction` command files** and **Minecraft Item & Block Models** for **Minecraft 26.3 (Data Pack format 101–121, Resource Pack format 46+)** referenced directly from the [Official Minecraft Wiki](https://minecraft.wiki/).

---

## Quick Navigation

1. **[.mcfunction & Function Macros](#1-mcfunction-syntax--rules)**
   - Directory structure (`data/<namespace>/function/`)
   - Syntax rules (no leading slash, line continuation with `\`, comments `#`)
   - Macros (`$command $(var)`) and dynamic invocation (`with`)
   - Function execution flow, `/return`, and tick/load lifecycle tags
   - *Full reference*: [references/mcfunction_reference.md](./references/mcfunction_reference.md)
   - *Working example*: [examples/macro_function.mcfunction](./examples/macro_function.mcfunction)

2. **[Modern Item Model Definitions](#2-modern-item-model-definitions-263--1214)**
   - Location: `assets/<namespace>/items/<id>.json`
   - Model types: `model`, `composite`, `condition`, `select`, `range_dispatch`, `special`, `empty`
   - Component binding (`minecraft:item_model`, `minecraft:custom_model_data`)
   - Tint sources (`constant`, `dye`, `potion`, `custom_model_data`, `team`)
   - *Full reference*: [references/item_model_definition_reference.md](./references/item_model_definition_reference.md)
   - *Working examples*:
     - [examples/item_definition_select.json](./examples/item_definition_select.json)
     - [examples/item_definition_range.json](./examples/item_definition_range.json)

3. **[Raw 3D JSON Models](#3-raw-3d-json-models)**
   - Location: `assets/<namespace>/models/item/` and `models/block/`
   - Structure (`parent`, `textures`, `elements`, `display`)
   - Coordinates (`-16.0` to `32.0`), UV mapping, and faces
   - *Full reference*: [references/raw_json_model_reference.md](./references/raw_json_model_reference.md)
   - *Working example*: [examples/custom_3d_model.json](./examples/custom_3d_model.json)

---

## 1. `.mcfunction` Syntax & Rules

### Directory Layout
> [!IMPORTANT]
> Since Minecraft 1.21+, the folder is **singular**: `data/<namespace>/function/`, and tags are placed in `data/<namespace>/tags/function/`. Do not use plural `functions`.

```text
data/<namespace>/
├── function/
│   ├── main.mcfunction
│   └── weapons/
│       └── attack.mcfunction
└── tags/function/
    ├── load.json
    └── tick.json
```

### Core Syntax Rules
- **No Leading Slash**: Write `give @s diamond 1`, never `/give`.
- **Comments**: Lines starting with `#` are ignored.
- **Line Continuation**: End a line with a single trailing backslash `\` to continue a long command across multiple lines:
  ```mcfunction
  # Multi-line summon command
  execute at @s run summon item_display ~ ~1 ~ \
    {transformation:{scale:[1.5f,1.5f,1.5f]}}
  ```
- **Context Preservation**: Contextual execution parameters (`as`, `at`, `facing`, `in`) do not persist across separate lines in an `.mcfunction` file. Every line executes with the function's entry context unless modified by `/execute` on that specific line.

### Function Macros & Dynamic Parameters
Any line starting with `$` is parsed dynamically at runtime using values supplied in a compound NBT tag:
```mcfunction
# file: data/kandy/function/cast_spell.mcfunction
$particle $(particle_type) ~ ~1 ~ 0.2 0.2 0.2 0.05 $(particle_count)
$damage @e[distance=..$(radius),type=!player] $(damage_amount) minecraft:magic
```
**Invoking Macros:**
- Directly: `/function kandy:cast_spell {particle_type:"flame", particle_count:30, radius:5, damage_amount:8}`
- From NBT storage/entity with `with`:
  ```mcfunction
  execute as @p run function kandy:cast_spell with entity @s SelectedItem.components."minecraft:custom_data".spell_params
  ```

### Flow Control with `/return`
- `/return <value>` exits immediately with an integer return value.
- `/return run <command>` executes the command, terminates the function, and returns the command's result.
- `/return fail` exits immediately with failure.
- When calling a function using `execute if function <namespace:id>`, the condition is satisfied if the function's return value is **not 0**.

---

## 2. Modern Item Model Definitions (26.3 / 1.21.4+)

In Minecraft 26.3, custom item visuals are configured using **Item Model Definitions** stored in `assets/<namespace>/items/<id>.json`. This replaces flat integer `CustomModelData` overrides.

### Attaching Models to Items
Items link to their definition using the modern `item_model` component:
```mcfunction
give @s minecraft:diamond_sword[item_model="kandy:swiftwind_blade"]
```

### Root Definition Structure
```json
{
  "hand_animation_on_swap": true,
  "oversized_in_gui": false,
  "swap_animation_scale": 1.0,
  "model": {
    "type": "minecraft:model",
    "model": "kandy:item/swiftwind"
  }
}
```

### Model Types Summary
| Type | Purpose | Primary Fields |
| :--- | :--- | :--- |
| `minecraft:model` | Simple static model | `"model"`, `"tints"` |
| `minecraft:composite` | Layer multiple models in one item | `"models": [...]` |
| `minecraft:condition` | Boolean branch (if/else) | `"property"`, `"on_true"`, `"on_false"` |
| `minecraft:select` | Match discrete values | `"property"`, `"cases": [...]`, `"fallback"` |
| `minecraft:range_dispatch` | Match float thresholds (durability, cooldown, timer) | `"property"`, `"entries": [...]`, `"scale"`, `"fallback"` |
| `minecraft:special` | Hardcoded entity-rendered item (shield, trident, banner) | `"base"`, `"model": {"type": ...}` |
| `minecraft:empty` | Invisible / transparent | None |

### Tint Sources (`tints`)
Apply dynamic coloring to raw model elements marked with `"tintindex"`:
- `minecraft:constant`: `{"type": "minecraft:constant", "value": -16711936}`
- `minecraft:dye`: `{"type": "minecraft:dye", "default": -1}`
- `minecraft:potion`: `{"type": "minecraft:potion", "default": -13083194}`
- `minecraft:custom_model_data`: `{"type": "minecraft:custom_model_data", "index": 0, "default": -1}`

---

## 3. Raw 3D JSON Models

Raw 3D models live in `assets/<namespace>/models/item/` and `models/block/`.

### Distinction: `item/generated` vs Blockbench 3D Elements
- **2D Item Textures**:
  ```json
  {
    "parent": "minecraft:item/generated",
    "textures": {
      "layer0": "kandy:item/swiftwind_sword"
    }
  }
  ```
  *(Never put an `"elements"` array inside a model with `"parent": "item/generated"` or `"item/handheld"`).*
- **Custom 3D Geometries**:
  Define custom cuboids using `"elements"` with coordinates clamped between `-16.0` and `32.0`. Specify display transforms (`thirdperson_righthand`, `firstperson_righthand`, `gui`, `ground`, `fixed`).

---

## 4. Verification & Testing Runbook

1. **Reload Data Pack**:
   ```mcfunction
   /reload
   ```
   Check instance logs (`logs/latest.log`) for function parse errors. If any line fails to parse, the entire function is rejected.
2. **Reload Resource Pack**:
   Press `F3 + T` in-game to reload resource packs and verify item model definitions.
3. **Inspect Output & Return Values**:
   ```mcfunction
   execute store result score #test var run function kandy:my_func
   tellraw @s ["Returned: ", {"score":{"name":"#test","objective":"var"}}]
   ```
4. **Test Custom Model Item**:
   ```mcfunction
   give @s minecraft:stick[item_model="kandy:custom_weapon",custom_name='"Custom Weapon"']
   ```
