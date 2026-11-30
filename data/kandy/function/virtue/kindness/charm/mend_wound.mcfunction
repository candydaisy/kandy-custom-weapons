# Run as and at the one being saved: +4 HP
execute if entity @s[type=minecraft:player] run effect give @s minecraft:instant_health 1 0
execute unless entity @s[type=minecraft:player] store result score #hp bst_tmp run data get entity @s Health 10
execute unless entity @s[type=minecraft:player] run scoreboard players add #hp bst_tmp 40
execute unless entity @s[type=minecraft:player] store result entity @s Health float 0.1 run scoreboard players get #hp bst_tmp
particle minecraft:heart ~ ~1.5 ~ 0.3 0.3 0.3 0 5
particle minecraft:cherry_leaves ~ ~1 ~ 0.4 0.5 0.4 0 12
