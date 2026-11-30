# Active: Gale Surge. Dash up to 7 blocks where you look; foes you pass through take 3 damage (4s cooldown, 3s from tier 2)
function kandy:virtue/tier
scoreboard players set @s kandy.cd.diligence 80
execute if score @s kandy.vt matches 2.. run scoreboard players set @s kandy.cd.diligence 60
scoreboard players operation @s kandy.cdmax.diligence = @s kandy.cd.diligence
tag @s add kandy.tem_wielder
tag @s add kandy.tem_busy
particle minecraft:gust ~ ~1 ~ 0 0 0 0 1
particle minecraft:cloud ~ ~1 ~ 0.3 0.3 0.3 0.05 10
playsound minecraft:entity.breeze.wind_burst player @a[distance=..16] ~ ~ ~ 1 1.2
scoreboard players set #steps tem_tmp 14
function kandy:team/tag_allies {r:12}
function kandy:virtue/diligence/weapon/surge_step
# Teammates you dash through aren't hurt; with the Whetstone (The Eternal Engine) they get Speed II for 4s
execute if entity @s[tag=kandy.diligence.set] run effect give @e[tag=kandy.tem_gust,tag=kandy.ally] minecraft:speed 4 1
tag @e[tag=kandy.ally] remove kandy.tem_gust
tag @a remove kandy.ally
execute as @e[tag=kandy.tem_gust] run damage @s 3 minecraft:mob_attack by @p[tag=kandy.tem_wielder]
tag @e[tag=kandy.tem_gust] remove kandy.tem_gust

# No fall damage until you land
attribute @s minecraft:fall_damage_multiplier modifier add kandy:tempest_surge -1 add_multiplied_total
tag @s add kandy.tem_nofall
scoreboard players set @s tem_fall 5
# Tier 3: the dash shakes off Slowness
execute if score @s kandy.vt matches 3 run effect clear @s minecraft:slowness
# The Eternal Engine (Whetstone carried): your armor mends 5 durability a piece
scoreboard players set #mended tem_tmp 0
execute if entity @s[tag=kandy.diligence.set] run function kandy:virtue/diligence/weapon/engine
# Surges in a fight deepen a tier 1 pike (tier 2 after 40); pieces mended by the Engine deepen a tier 2 pike (tier 3 after 40)
execute if score @s kandy.vt matches 1 if score @s tem_cmb matches 1.. run function kandy:virtue/deed {virtue:"diligence",need:40,what:"Gale Surges in a fight",name:"Diligence",color:"#9ca3af"}
execute if score @s kandy.vt matches 2 if score #mended tem_tmp matches 1.. run function kandy:virtue/deed {virtue:"diligence",need:40,what:"pieces mended on the move",name:"Diligence",color:"#9ca3af"}
tag @s remove kandy.tem_busy
tag @s remove kandy.tem_wielder
return 1
