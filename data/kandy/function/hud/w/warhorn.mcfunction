scoreboard players set #vis hud_v 0
execute if entity @s[tag=kandy.charity.w] run scoreboard players set #vis hud_v 1
execute if entity @s[tag=kandy.charity.wi] if score @s kandy.cd.charity matches 1.. run scoreboard players set #vis hud_v 1
execute if score #vis hud_v matches 0 if entity @s[tag=kandy.hud.wh_horn] run function kandy:hud/hide {bar:"wh_horn"}
execute if score #vis hud_v matches 1 run tag @s add kandy.hud.wh_horn
execute if score #vis hud_v matches 1 run function kandy:hud/b/wh_horn with storage kandy:hud
