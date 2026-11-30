# Advancement reward: the mace hit something. It drags and Grounds; a sneaking, airborne hit also slams
advancement revoke @s only kandy:virtue/humility/hit
# Our own bonus damage counts as a hit too (here and for the Humble Stone), so ignore hits made while one is being resolved
execute if entity @s[tag=kandy.hum_busy] run return 0
tag @s add kandy.hum_busy
function kandy:virtue/tier
function kandy:util/tag_victims
scoreboard players set @e[tag=kandy.victim] grav_pull 60

# Lowly Stance: +15% of the mace's damage to foes level with or above you (half a block of slack)
execute store result score #y hum_tmp run data get entity @s Pos[1] 10
scoreboard players remove #y hum_tmp 5
execute store result storage kandy:virtue hum.amt float 0.00015 run attribute @s minecraft:attack_damage get 1000
execute as @e[tag=kandy.victim] store result score @s hum_tmp run data get entity @s Pos[1] 10
execute as @e[tag=kandy.victim] if score @s hum_tmp >= #y hum_tmp at @s run function kandy:virtue/humility/weapon/lowly with storage kandy:virtue hum

# Earthbound: Grounded for 3s (4s from tier 2)
execute if score @s kandy.vt matches ..1 run scoreboard players set @e[tag=kandy.victim] hum_gr 60
execute if score @s kandy.vt matches 2.. run scoreboard players set @e[tag=kandy.victim] hum_gr 80
execute as @e[tag=kandy.victim,tag=!kandy.hum_grounded] run function kandy:virtue/humility/weapon/ground

# Slam: 6 extra damage on the same tick as the hit; at tier 3 it also sends a 6-damage shockwave through the earth (4 blocks)
execute if entity @s[nbt={OnGround:0b}] if predicate kandy:sneaking run tag @e[tag=kandy.victim] add kandy.grav_slam
execute as @e[tag=kandy.victim,tag=kandy.grav_slam] run damage @s 6 kandy:worldbreaker_slam by @p[tag=kandy.hum_busy]
execute if score @s kandy.vt matches 3 if entity @e[tag=kandy.victim,tag=kandy.grav_slam] at @s run function kandy:virtue/humility/weapon/shockwave

# A tier 2 mace deepens with kills on mightier foes (tier 3 after 20)
execute if score @s kandy.vt matches 2 run function kandy:virtue/humility/weapon/kill_deeds
tag @e[tag=kandy.victim] remove kandy.victim
tag @s remove kandy.hum_busy
