# Minecraft 26.3 Raw 3D JSON Models Reference Guide

*Source: [Official Minecraft Wiki: Model](https://minecraft.wiki/w/Model)*

---

## 1. Directory Structure & Naming

Raw block and item models are stored under `assets/<namespace>/models/`:

```text
assets/<namespace>/
└── models/
    ├── block/
    │   └── custom_altar.json
    └── item/
        ├── swiftwind.json
        └── staff_gem.json
```

---

## 2. Model Structure

A model JSON file has four primary root objects:
1. `parent`: Inherits elements, textures, or display transformations from another model.
2. `textures`: Defines texture variables referenced by faces or parent models.
3. `elements`: Defines individual 3D boxes (cuboids).
4. `display`: Configures translation, rotation, and scaling in each perspective.

---

## 3. Flat 2D Items vs Custom 3D Elements

> [!CAUTION]
> Do NOT combine `"parent": "minecraft:item/generated"` or `"minecraft:item/handheld"` with an `"elements"` array in the same file.

### Flat 2D Extruded Items (`item/generated`)
Minecraft automatically generates a 3D pixelated mesh from a 2D PNG file using layer variables:
```json
{
  "parent": "minecraft:item/handheld",
  "textures": {
    "layer0": "kandy:item/swiftwind_sword"
  }
}
```
- `"item/generated"`: For items held flat (food, materials, ingots).
- `"item/handheld"`: For tools and weapons held by the handle at a standard angle.
- Layers: `layer0`, `layer1`, `layer2` (useful for trims or composite overlays).

---

## 4. Custom 3D Block & Item Geometry (`elements`)

When defining custom 3D geometry (e.g. from Blockbench), omit `parent` or set it to `minecraft:block/block` or `builtin/entity`.

```json
{
  "credit": "Made with Blockbench",
  "textures": {
    "0": "kandy:item/custom_dagger",
    "particle": "kandy:item/custom_dagger"
  },
  "elements": [
    {
      "name": "blade",
      "from": [7.0, 0.0, 7.0],
      "to": [9.0, 16.0, 9.0],
      "rotation": {
        "origin": [8.0, 8.0, 8.0],
        "axis": "y",
        "angle": 0.0
      },
      "faces": {
        "north": { "uv": [0.0, 0.0, 2.0, 16.0], "texture": "#0" },
        "east":  { "uv": [2.0, 0.0, 4.0, 16.0], "texture": "#0" },
        "south": { "uv": [4.0, 0.0, 6.0, 16.0], "texture": "#0" },
        "west":  { "uv": [6.0, 0.0, 8.0, 16.0], "texture": "#0" },
        "up":    { "uv": [8.0, 0.0, 10.0, 2.0], "texture": "#0" },
        "down":  { "uv": [10.0, 0.0, 12.0, 2.0], "texture": "#0" }
      }
    }
  ]
}
```

### Element Coordinate Bounds
- `from` and `to`: Floats representing `[x, y, z]` coordinates.
- Valid coordinate bounds are between `-16.0` and `32.0` (relative to a 16x16 standard block cube). Anything outside this range will fail to render or be clipped.

### Face Attributes
- `uv`: `[x1, y1, x2, y2]` coordinates in texture space (0.0 to 16.0).
- `texture`: A texture variable starting with `#` (e.g. `"#0"`, `"#texture"`).
- `cullface`: (Blocks only) Face name to test against neighboring opaque blocks (`north`, `south`, `east`, `west`, `up`, `down`). If an adjacent block is opaque, this face won't be rendered.
- `tintindex`: Assigns an integer index to this face to be colored by tint sources in the Item Model Definition.

---

## 5. Perspective Display Transformations (`display`)

Controls how the model renders across different viewpoints:

```json
{
  "display": {
    "thirdperson_righthand": {
      "rotation": [0, -90, 55],
      "translation": [0, 1.5, -0.5],
      "scale": [0.85, 0.85, 0.85]
    },
    "thirdperson_lefthand": {
      "rotation": [0, 90, -55],
      "translation": [0, 1.5, -0.5],
      "scale": [0.85, 0.85, 0.85]
    },
    "firstperson_righthand": {
      "rotation": [0, -90, 25],
      "translation": [1.13, 3.2, 1.13],
      "scale": [0.68, 0.68, 0.68]
    },
    "firstperson_lefthand": {
      "rotation": [0, 90, -25],
      "translation": [1.13, 3.2, 1.13],
      "scale": [0.68, 0.68, 0.68]
    },
    "gui": {
      "rotation": [0, 0, 0],
      "translation": [0, 0, 0],
      "scale": [1, 1, 1]
    },
    "ground": {
      "rotation": [0, 0, 0],
      "translation": [0, 2, 0],
      "scale": [0.5, 0.5, 0.5]
    },
    "fixed": {
      "rotation": [0, 180, 0],
      "translation": [0, 0, 0],
      "scale": [1, 1, 1]
    }
  }
}
```

### Standard Handheld Inheritance
If creating a 3D weapon or tool that should align with vanilla holding angles, you can inherit default displays by specifying:
```json
"parent": "minecraft:item/handheld"
```
Or define custom display parameters tuned in [Blockbench](https://www.blockbench.net/).
