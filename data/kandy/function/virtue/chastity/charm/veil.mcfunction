# Run as a Chastity set holder. At full health: Resistance II (the first blow is softened) and no lingering debuffs
# shortcut: the design halves projectile damage only; this softens any first blow. Split by damage type if PvP needs it
execute store result score #hp alch_tmp run data get entity @s Health 10
execute store result score #max alch_tmp run attribute @s minecraft:max_health get 10
execute if score #hp alch_tmp < #max alch_tmp run return 0
tag @s add kandy.ecl_veil
effect give @s minecraft:resistance 1 1 true
effect clear @s minecraft:poison
effect clear @s minecraft:wither
effect clear @s minecraft:weakness
effect clear @s minecraft:mining_fatigue
effect clear @s minecraft:blindness
effect clear @s minecraft:nausea
effect clear @s minecraft:hunger
