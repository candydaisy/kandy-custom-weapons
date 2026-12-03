scoreboard players set #vis hud_v 0
execute if entity @s[tag=kandy.gluttony.w] run scoreboard players set #vis hud_v 1
execute if score #vis hud_v matches 0 if entity @s[tag=kandy.hud.echoes] run function kandy:hud/hide {bar:"echoes"}
execute if score #vis hud_v matches 1 run tag @s add kandy.hud.echoes
execute if score #vis hud_v matches 1 run function kandy:hud/b/echoes with storage kandy:hud

scoreboard players set #vis hud_v 0
execute if entity @s[tag=kandy.gluttony.w] run scoreboard players set #vis hud_v 1
execute if entity @s[tag=kandy.gluttony.wi] if score @s kandy.cd.gluttony matches 1.. run scoreboard players set #vis hud_v 1
execute if score #vis hud_v matches 0 if entity @s[tag=kandy.hud.soul_devour] run function kandy:hud/hide {bar:"soul_devour"}
execute if score #vis hud_v matches 1 run tag @s add kandy.hud.soul_devour
execute if score #vis hud_v matches 1 run function kandy:hud/b/soul_devour with storage kandy:hud
