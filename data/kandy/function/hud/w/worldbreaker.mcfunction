scoreboard players set #vis hud_v 0
execute if entity @s[tag=kandy.humility.w] run scoreboard players set #vis hud_v 1
execute if entity @s[tag=kandy.humility.wi] if score @s kandy.cd.humility matches 1.. run scoreboard players set #vis hud_v 1
execute if score #vis hud_v matches 0 if entity @s[tag=kandy.hud.gravity] run function kandy:hud/hide {bar:"gravity"}
execute if score #vis hud_v matches 1 run tag @s add kandy.hud.gravity
execute if score #vis hud_v matches 1 run function kandy:hud/b/gravity with storage kandy:hud
