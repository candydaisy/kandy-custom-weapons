# Advancement reward: a blow of 4+ hearts landed. St. Anthony's Shield (Rosary carried, ordinary hand): half of it heals back,
# and starving teammates (3 shanks or less) within 8 blocks are fed
advancement revoke @s only kandy:virtue/temperance/blow
execute unless entity @s[tag=kandy.temperance.set] run return 0
effect give @s minecraft:instant_health 1 0 true
execute at @s run function kandy:team/tag_allies {r:8}
effect give @a[tag=kandy.ally,scores={asc_food=..6}] minecraft:saturation 1 2 true
tag @a remove kandy.ally
execute at @s run particle minecraft:white_smoke ~ ~1 ~ 0.4 0.6 0.4 0.02 15
execute at @s run playsound minecraft:entity.iron_golem.repair player @a[distance=..16] ~ ~ ~ 1 1
