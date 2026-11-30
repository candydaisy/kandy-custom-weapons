# Minecraft 26.3 `.mcfunction` Reference Guide

*Source: [Official Minecraft Wiki: Function (Java Edition)](https://minecraft.wiki/w/Function_(Java_Edition))*

---

## 1. Directory Structure & Naming Conventions

Since Minecraft 1.21 and throughout Minecraft 26.3, data pack functions and tags use singular directory names:

```text
data/<namespace>/
├── function/
│   ├── load.mcfunction
│   ├── tick.mcfunction
│   └── weapon/
│       ├── give.mcfunction
│       └── attack.mcfunction
└── tags/function/
    ├── load.json
    └── tick.json
```

- **File extension**: Must be `.mcfunction`.
- **Namespaced ID**: Mapped from the file path.
  - `data/kandy/function/weapons/give.mcfunction` -> `kandy:weapons/give`
  - `data/kandy/function/init.mcfunction` -> `kandy:init`

---

## 2. Syntax & Execution Rules

1. **No Leading Slash**:
   Commands inside `.mcfunction` files do NOT start with `/`.
   ```mcfunction
   # Correct
   give @s diamond 1
   
   # Incorrect (will cause parse error on load)
   /give @s diamond 1
   ```

2. **Comments**:
   Any line starting with `#` is a comment and ignored during execution.
   ```mcfunction
   # This is a comment
   ```

3. **Whitespace & Indentation**:
   Tabs and spaces before or after a command are ignored, allowing structured indentation for readability:
   ```mcfunction
   execute as @a at @s run tag @s add in_zone
   ```

4. **Line Continuation**:
   A single backslash (`\`) as the last non-whitespace character on a line allows splitting long commands over multiple lines. Leading and trailing whitespace on continued lines are stripped:
   ```mcfunction
   execute as @a[tag=active_spell] at @s \
     anchored eyes \
     positioned ^ ^ ^1.5 \
     run particle minecraft:soul_fire_flame ~ ~ ~ 0.1 0.1 0.1 0.02 5
   ```

5. **Command Length & Sequence Limits**:
   - Commands inside `.mcfunction` files are not constrained by the 32,500 character limit of command blocks.
   - The total number of commands executed in a single function call sequence obeys the gamerule:
     ```mcfunction
     gamerule max_command_sequence_length 65536
     ```
     Any command past this limit in a tick is ignored.

6. **Context Persistence**:
   - Each command line in a function runs in the invocation context (the executing entity `@s`, position `~ ~ ~`, rotation, dimension, anchor) established when the function was called.
   - Changing context on one line (e.g. `execute as @e[type=zombie] run ...`) does **not** carry over to the subsequent lines in the file.

---

## 3. Function Macros

Introduced in 1.20.2 and standard in 26.3, **Function Macros** allow dynamic command construction at runtime.

### Macro Syntax
- Macro lines **must begin with a `$`**.
- Variables are defined using `$(variable_name)`.
- Valid variable name characters: `a-z`, `A-Z`, `0-9`, `_`.
- Non-macro lines (without `$`) are pre-parsed and cached at `/reload`. Macro lines are evaluated and parsed dynamically at runtime.

### Example Macro File (`kandy:summon_bullet.mcfunction`):
```mcfunction
# Macro function to summon a projectile with custom motion and tag
$summon fireball ~ ~1 ~ {Motion:[$(vx),$(vy),$(vz)],power:[$(px),$(py),$(pz)],Tags:["$(bullet_tag)"]}
$particle flame ~ ~1 ~ 0.1 0.1 0.1 0.05 $(particle_count)
```

### Invocation Methods
1. **With Inline SNBT Compound**:
   ```mcfunction
   function kandy:summon_bullet {vx:0.5d, vy:0.1d, vz:0.0d, px:0.1d, py:0.02d, pz:0.0d, bullet_tag:"fire_burst", particle_count:20}
   ```
2. **With Data Source (`with`)**:
   Read compound NBT from an entity, block entity, or storage:
   ```mcfunction
   # From player selected item custom data
   execute as @a[tag=mage] run function kandy:cast_spell with entity @s SelectedItem.components."minecraft:custom_data".spell

   # From command storage
   function kandy:render_ui with storage kandy:state current_menu
   
   # From block entity
   function kandy:process_chest with block 100 64 200 Items[0].components."minecraft:custom_data"
   ```

### Value Insertion Format
- **Strings**: Inserted directly without quotes (e.g. `"tag_name"` becomes `tag_name`).
- **Numbers**: Converted to plain numeric text with all type suffixes (`b`, `s`, `f`, `d`, `L`) stripped. Booleans (`true`/`false`) become `1` and `0`.
- **Compounds & Lists**: Output as canonical SNBT formatting.

---

## 4. Control Flow: `/return` Command

The `/return` command allows early exit and value transmission from functions.

| Command | Effect | Return Value | Success Status |
| :--- | :--- | :--- | :--- |
| `return <value>` | Immediately stops the function | Specified integer | Success (if value != 0), else Failure |
| `return run <command>` | Runs the command, stops function, and forwards command result | Command's result integer | Based on command success |
| `return fail` | Immediately stops the function | 0 | Failure |

### Conditional Exits
Combine `/return` with `execute if|unless`:
```mcfunction
# Check if player has mana
execute unless score @s mana matches 10.. run return fail

# Deduct mana and continue
scoreboard players remove @s mana 10
say Spell successfully cast!
return 1
```

### Checking Function Results
You can evaluate a function's return code directly in `/execute`:
```mcfunction
execute if function kandy:validate_target run say Target is valid!
```
*(The sub-condition passes if `kandy:validate_target` executes `/return` with a non-zero value).*

To store the integer return value into a scoreboard:
```mcfunction
execute store result score @s result_score run function kandy:calculate_damage
```

---

## 5. Lifecycle Function Tags

Data packs use function tags in `data/<namespace>/tags/function/` to hook into game lifecycle events:

### `#minecraft:load` (`data/minecraft/tags/function/load.json`)
Runs once when the world loads, when the server starts, or immediately upon running `/reload`.
```json
{
  "values": [
    "kandy:setup"
  ]
}
```
> [!NOTE]
> Functions in `#minecraft:load` run before players fully join the world. Entity selectors like `@a` or `@p` will not find players in load functions. Use this for scoreboard initialization, gamerules, and command storage setup.

### `#minecraft:tick` (`data/minecraft/tags/function/tick.json`)
Runs once every game tick (20 times per second), at the beginning of each tick:
```json
{
  "values": [
    "kandy:main_tick"
  ]
}
```

### Tick Execution Hierarchy
In every server tick, functions are processed in the following strict order:
1. Advancements reward functions
2. Enchantment entity effects (`run_function`)
3. Functions listed in `#minecraft:tick` (top-to-bottom)
4. Scheduled functions (`/schedule`) whose delay elapsed
5. Commands triggered by command blocks and players

---

## 6. Schedulers & Timers

The `/schedule` command queues a function to run after a delay without blocking execution:
```mcfunction
# Schedule a function to run in 60 ticks (3 seconds)
schedule function kandy:respawn_boss 60t append

# Replace any existing scheduled invocation of this function
schedule function kandy:shield_recharge 100t replace

# Clear a scheduled function
schedule clear kandy:shield_recharge
```
Time units: `t` (ticks, default), `s` (seconds = 20t), `d` (Minecraft days = 24000t).
