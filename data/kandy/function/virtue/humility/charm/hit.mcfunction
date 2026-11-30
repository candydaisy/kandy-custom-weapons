# Advancement reward: a melee hit by anyone; Humble Stone carriers strike harder at foes with more health than they have
advancement revoke @s only kandy:virtue/humility/charm_hit
execute unless entity @s[tag=kandy.humility.c] run return 0
# Shares the mace's guard: bonus damage from either counts as a hit too
execute if entity @s[tag=kandy.hum_busy] run return 0
tag @s add kandy.hum_busy
function kandy:util/tag_victims
# Humbler of Giants: +20% of your attack damage to foes left with more health than you
execute store result score #me hum_tmp run data get entity @s Health 10
execute store result storage kandy:virtue humc.amt float 0.0002 run attribute @s minecraft:attack_damage get 1000
execute as @e[tag=kandy.victim] store result score @s hum_tmp run data get entity @s Health 10
execute as @e[tag=kandy.victim] if score @s hum_tmp > #me hum_tmp at @s run function kandy:virtue/humility/charm/humble with storage kandy:virtue humc
tag @e[tag=kandy.victim] remove kandy.victim
tag @s remove kandy.hum_busy
