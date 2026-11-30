# ==============================================================================
# Example: Advanced Macro Function with Early Exit & Dynamic Evaluation
# Path: data/<namespace>/function/spells/cast_elemental.mcfunction
# Invocation:
#   /function example:spells/cast_elemental {element:"fire", power:15, radius:4.5f}
# Or via NBT storage / item:
#   /execute as @p run function example:spells/cast_elemental with storage example:data spell_args
# ==============================================================================

# 1. Validation: Ensure executing entity is a player with sufficient mana
execute unless entity @s[type=player] run return fail
execute unless score @s mana matches 10.. run return run \
  tellraw @s {"text":"[!] Insufficient mana to cast this spell.","color":"red"}

# 2. Deduct resource
scoreboard players remove @s mana 10

# 3. Macro Lines: Preceded with '$', evaluating $(element), $(power), and $(radius)
$title @s actionbar {"text":"Casting $(element) spell!","color":"gold"}

# Multi-line macro command using backslash continuation
$execute at @s anchored eyes positioned ^ ^ ^1 \
  run particle minecraft:$(element)_flame ~ ~ ~ 0.2 0.2 0.2 0.05 25

$damage @e[type=!player,distance=..$(radius)] $(power) minecraft:magic by @s

# 4. Successful completion return code (returns 1 to caller)
return 1
