# Minecraft 26.3 Item Model Definition Reference Guide

*Source: [Official Minecraft Wiki: Items model definition](https://minecraft.wiki/w/Items_model_definition)*

---

## 1. Overview & File Location

Introduced in Java Edition 1.21.4 and continuing in 26.3, **Item Model Definitions** (also called *Client Items* or *Itemstates*) are JSON files that process and choose how an item is visually rendered.

- **File Path**: `assets/<namespace>/items/<item_name>.json`
- **Referencing in Commands**:
  Use the `item_model` data component:
  ```mcfunction
  give @s diamond_sword[item_model="kandy:swiftwind"]
  ```
  *(This instructs the client to load `assets/kandy/items/swiftwind.json`).*

---

## 2. Root Structure

An item definition JSON file contains a root object with top-level animation controls and a mandatory `model` object:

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

### Root Fields
| Field | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `model` | Object | *Required* | The root **Items model** processor object. |
| `hand_animation_on_swap` | Boolean | `true` | Whether a down-and-up animation plays in 1st person when swapping slots or updating components. |
| `oversized_in_gui` | Boolean | `false` | Allows the item model to render larger than a 16x16 inventory slot without being clipped. |
| `swap_animation_scale` | Float | `1.0` | Controls the speed of the item ducking animation during slot changes. |

---

## 3. Items Model Types

The `model` object specifies a `type` that defines rendering behavior. Model processors can be nested hierarchically.

### 3.1 `minecraft:model`
Renders a raw 3D or 2D JSON model located in `assets/<namespace>/models/`.

```json
{
  "type": "minecraft:model",
  "model": "kandy:item/bloodpact_blade",
  "tints": [
    {
      "type": "minecraft:constant",
      "value": -65536
    }
  ]
}
```
- **`model`**: Namespaced ID of the raw model file (e.g. `kandy:item/bloodpact_blade` maps to `assets/kandy/models/item/bloodpact_blade.json`).
- **`tints`** *(Optional)*: Array of tint sources mapped sequentially to the model element's `"tintindex"` (index 0, index 1, etc.).

#### Tint Source Types:
- **`minecraft:constant`**: `{"type": "minecraft:constant", "value": -16711936}` (RGB packed integer or `[R, G, B]` floats `0.0–1.0`).
- **`minecraft:dye`**: Uses color from `minecraft:dyed_color` component.
  `{"type": "minecraft:dye", "default": -1}`
- **`minecraft:potion`**: Extracts color from `minecraft:potion_contents`.
  `{"type": "minecraft:potion", "default": -13083194}`
- **`minecraft:custom_model_data`**: Reads a color from the `colors` list in `minecraft:custom_model_data`.
  `{"type": "minecraft:custom_model_data", "index": 0, "default": -1}`
- **`minecraft:team`**: Evaluates the holding player's scoreboard team color.
  `{"type": "minecraft:team", "default": -1}`
- **`minecraft:grass`**: Samples `textures/colormap/grass.png` based on `temperature` and `downfall`.

---

### 3.2 `minecraft:composite`
Renders multiple sub-models overlaid in the exact same item space.

```json
{
  "type": "minecraft:composite",
  "models": [
    {
      "type": "minecraft:model",
      "model": "kandy:item/staff_base"
    },
    {
      "type": "minecraft:model",
      "model": "kandy:item/staff_gem"
    }
  ]
}
```

---

### 3.3 `minecraft:condition`
Evaluates a boolean condition to select between `on_true` and `on_false` models.

```json
{
  "type": "minecraft:condition",
  "property": "minecraft:using_item",
  "on_true": {
    "type": "minecraft:model",
    "model": "kandy:item/shield_blocking"
  },
  "on_false": {
    "type": "minecraft:model",
    "model": "kandy:item/shield_idle"
  }
}
```

#### Supported Boolean Properties:
| Property | Condition for `true` |
| :--- | :--- |
| `minecraft:using_item` | The player is actively right-clicking/using the item (e.g. drawing bow, blocking shield, eating). |
| `minecraft:selected` | Item is currently selected in the player's active hotbar slot. |
| `minecraft:carried` | Item is being held / dragged by the cursor inside an inventory GUI. |
| `minecraft:damaged` | Item has taken durability damage at least once. |
| `minecraft:broken` | Item has exactly 1 durability point left before breaking. |
| `minecraft:extended_view`| Player is holding Shift while hovering the item in a GUI. |
| `minecraft:fishing_rod/cast` | Active fishing rod has a bobber deployed. |
| `minecraft:bundle/has_selected_item` | Bundle is currently open in GUI. |
| `minecraft:has_component`| Item has specific component: `{"component": "minecraft:enchantment_glint_override"}`. |
| `minecraft:keybind_down` | Specified keybind is pressed: `{"keybind": "key.use"}`. |
| `minecraft:view_entity` | Context entity is the local client-controlled player. |
| `minecraft:custom_model_data` | Matches boolean in `flags` list: `{"index": 0}`. |

---

### 3.4 `minecraft:select`
Branches rendering based on discrete strings or states (analogous to a `switch` statement).

```json
{
  "type": "minecraft:select",
  "property": "minecraft:display_context",
  "cases": [
    {
      "when": "gui",
      "model": {
        "type": "minecraft:model",
        "model": "kandy:item/giant_hammer_gui"
      }
    },
    {
      "when": ["firstperson_righthand", "firstperson_lefthand"],
      "model": {
        "type": "minecraft:model",
        "model": "kandy:item/giant_hammer_fp"
      }
    }
  ],
  "fallback": {
    "type": "minecraft:model",
    "model": "kandy:item/giant_hammer_world"
  }
}
```

#### Supported Select Properties:
- `minecraft:display_context`: Where the item is rendering (`gui`, `ground`, `fixed`, `head`, `firstperson_righthand`, `firstperson_lefthand`, `thirdperson_righthand`, `thirdperson_lefthand`, `on_shelf`).
- `minecraft:custom_model_data`: Matches strings from the `strings` array in `custom_model_data` component:
  ```json
  "property": "minecraft:custom_model_data",
  "index": 0,
  "cases": [
    { "when": "poison", "model": { ... } },
    { "when": "fire", "model": { ... } }
  ]
  ```
- `minecraft:charge_type`: Crossbow projectile charge (`none`, `arrow`, `rocket`).
- `minecraft:trim_material`: Value of the `material` in `minecraft:trim`.
- `minecraft:context_dimension`: Current dimension ID (e.g. `minecraft:the_nether`).
- `minecraft:main_hand`: Holding player's dominant hand (`left`, `right`).

---

### 3.5 `minecraft:range_dispatch`
Selects models based on continuous numeric values (threshold matching, picking the highest entry where `value >= threshold`).

```json
{
  "type": "minecraft:range_dispatch",
  "property": "minecraft:damage",
  "scale": 1.0,
  "entries": [
    {
      "threshold": 0.0,
      "model": { "type": "minecraft:model", "model": "kandy:item/sword_pristine" }
    },
    {
      "threshold": 0.5,
      "model": { "type": "minecraft:model", "model": "kandy:item/sword_worn" }
    },
    {
      "threshold": 0.85,
      "model": { "type": "minecraft:model", "model": "kandy:item/sword_broken" }
    }
  ],
  "fallback": {
    "type": "minecraft:model",
    "model": "kandy:item/sword_pristine"
  }
}
```

#### Supported Numeric Properties:
- `minecraft:damage`: Item durability damage (`normalize: true` produces float `0.0–1.0`).
- `minecraft:cooldown`: Remaining item cooldown float `0.0–1.0`.
- `minecraft:use_duration`: Ticks an item has been in use (`remaining: true` counts remaining).
- `minecraft:crossbow/pull`: Crossbow draw stage `0.0–1.0`.
- `minecraft:bundle/fullness`: Weight ratio of bundle contents.
- `minecraft:count`: Item stack count (`normalize: true` divides by max stack size).
- `minecraft:time`: In-game daylight or moon phase (`source: "daytime" | "moon_phase" | "random"`).
- `minecraft:compass`: Direction angle `0.0–1.0` (`target: "spawn" | "lodestone" | "recovery"`).
- `minecraft:custom_model_data`: Reads float from `floats` array (`index: 0`).

---

### 3.6 `minecraft:special`
Used for items that use custom entity renderers rather than static block/item models (like Shields, Tridents, Conduits, Decorated Pots).
```json
{
  "type": "minecraft:special",
  "base": "minecraft:item/shield",
  "model": {
    "type": "minecraft:shield"
  }
}
```

---

## 4. Modern Component Data Format

When giving items in `.mcfunction`, attach modern components:

### Specifying Model ID
```mcfunction
give @s diamond_axe[item_model="kandy:pyroclast_cleaver"]
```

### Specifying Structured `custom_model_data`
In modern Minecraft, `custom_model_data` supports 4 typed lists (`floats`, `flags`, `strings`, `colors`):
```mcfunction
give @s iron_sword[\
  item_model="kandy:elemental_blade",\
  custom_model_data={strings:["frost"],flags:[true],floats:[0.75f],colors:[-16711681]}\
]
```
- Strings match `select` -> `custom_model_data`.
- Flags match `condition` -> `custom_model_data`.
- Floats match `range_dispatch` -> `custom_model_data`.
- Colors apply in `minecraft:model` -> `tints` -> `custom_model_data`.
