# Active: Mending Pulse. Teammates within 8 blocks (10 from tier 2) heal 2 hearts (about 3.5 from tier 2); the badly hurt also regenerate
function kandy:virtue/tier
scoreboard players set @s kandy.cd.kindness 240
scoreboard players set @s kandy.cdmax.kindness 240
execute if score @s kandy.vt matches ..1 run function kandy:team/tag_allies {r:8}
execute if score @s kandy.vt matches 2.. run function kandy:team/tag_allies {r:10}
effect give @a[tag=kandy.ally] minecraft:instant_health 1 0
execute if score @s kandy.vt matches 2.. run effect give @a[tag=kandy.ally] minecraft:regeneration 3 1
# shortcut: "below half health" is 10 HP or less, ignoring max health bonuses
effect give @a[tag=kandy.ally,scores={hp=..10}] minecraft:regeneration 4 0
execute as @a[tag=kandy.ally] at @s run particle minecraft:heart ~ ~1.8 ~ 0.3 0.2 0.3 0 3
# Each teammate healed is 2 hearts toward tier 2 (100)
tag @s add kandy.lb_healer
execute if score @s kandy.vt matches 1 as @a[tag=kandy.ally] as @p[tag=kandy.lb_healer] run function kandy:virtue/kindness/weapon/healed {n:2}
tag @s remove kandy.lb_healer
tag @a remove kandy.ally
# Healer's Oath: your own share is a gentle Regeneration instead
effect give @s minecraft:regeneration 4 1
particle minecraft:cherry_leaves ~ ~1 ~ 3 0.5 3 0 40
particle minecraft:happy_villager ~ ~1 ~ 3 0.5 3 0 15
playsound minecraft:block.azalea_leaves.place player @a[distance=..16] ~ ~ ~ 1 1.4
return 1
