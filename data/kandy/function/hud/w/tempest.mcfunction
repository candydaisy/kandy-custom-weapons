scoreboard players set #vis hud_v 0
execute if entity @s[tag=kandy.diligence.w] run scoreboard players set #vis hud_v 1
execute if entity @s[tag=kandy.diligence.wi] if score @s kandy.cd.diligence matches 1.. run scoreboard players set #vis hud_v 1
execute if score #vis hud_v matches 0 if entity @s[tag=kandy.hud.tem_surge] run function kandy:hud/hide {bar:"tem_surge"}
execute if score #vis hud_v matches 1 run tag @s add kandy.hud.tem_surge
execute if score #vis hud_v matches 1 run function kandy:hud/b/tem_surge with storage kandy:hud

scoreboard players set #vis hud_v 0
execute if entity @s[tag=kandy.diligence.w] run scoreboard players set #vis hud_v 1
execute if entity @s[tag=kandy.diligence.wi] if score @s tem_scd matches 1.. run scoreboard players set #vis hud_v 1
execute if score #vis hud_v matches 0 if entity @s[tag=kandy.hud.tem_wrath] run function kandy:hud/hide {bar:"tem_wrath"}
execute if score #vis hud_v matches 1 run tag @s add kandy.hud.tem_wrath
execute if score #vis hud_v matches 1 run function kandy:hud/b/tem_wrath with storage kandy:hud
