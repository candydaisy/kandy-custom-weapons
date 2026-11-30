# Advancement reward: a melee hit by anyone. Coil carriers: at 100% Static the strike discharges;
# below it, Inner Restraint spends the Static for nothing. Two strikes within half a second: Weakness I for 2s
advancement revoke @s only kandy:virtue/patience/hit
execute unless entity @s[tag=kandy.patience.c] run return 0
# Our own discharge damage counts as a hit too, so ignore hits made while one is being resolved
execute if entity @s[tag=kandy.stc_busy] run return 0
execute if score @s stc_last matches ..9 run effect give @s minecraft:weakness 2 0
scoreboard players set @s stc_last 0
execute unless score @s stc_static matches 100.. run return run scoreboard players set @s stc_static 0
tag @s add kandy.stc_busy
function kandy:util/tag_victims
execute as @e[tag=kandy.victim] run damage @s 4 kandy:tempest_lightning by @p[tag=kandy.stc_busy]
effect give @e[tag=kandy.victim] minecraft:slowness 1 1
execute as @e[tag=kandy.victim] at @s run particle minecraft:electric_spark ~ ~1 ~ 0.3 0.6 0.3 0.2 25
execute if entity @e[tag=kandy.victim] run function kandy:virtue/patience/charm/discharged
tag @e[tag=kandy.victim] remove kandy.victim
tag @s remove kandy.stc_busy
