scoreboard players set #vis hud_v 0
execute if entity @s[tag=kandy.wrath.w] run scoreboard players set #vis hud_v 1
execute if entity @s[tag=kandy.wrath.wi] if score @s pyro_od matches 1.. run scoreboard players set #vis hud_v 1
execute if entity @s[tag=kandy.wrath.wi] if score @s pyro_oh matches 1.. run scoreboard players set #vis hud_v 1
execute if score #vis hud_v matches 0 if entity @s[tag=kandy.hud.pyro_heat] run function kandy:hud/hide {bar:"pyro_heat"}
execute if score #vis hud_v matches 1 run tag @s add kandy.hud.pyro_heat
execute if score #vis hud_v matches 1 run function kandy:hud/b/pyro_heat with storage kandy:hud

scoreboard players set #vis hud_v 0
execute if entity @s[tag=kandy.wrath.w] run scoreboard players set #vis hud_v 1
execute if entity @s[tag=kandy.wrath.wi] if score @s kandy.cd.wrath matches 1.. run scoreboard players set #vis hud_v 1
execute if score #vis hud_v matches 0 if entity @s[tag=kandy.hud.pyro_fissure] run function kandy:hud/hide {bar:"pyro_fissure"}
execute if score #vis hud_v matches 1 run tag @s add kandy.hud.pyro_fissure
execute if score #vis hud_v matches 1 run function kandy:hud/b/pyro_fissure with storage kandy:hud
