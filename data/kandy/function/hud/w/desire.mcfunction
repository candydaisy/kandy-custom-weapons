scoreboard players set #vis hud_v 0
execute if entity @s[tag=kandy.lust.w] run scoreboard players set #vis hud_v 1
execute if score #vis hud_v matches 0 if entity @s[tag=kandy.hud.momentum] run function kandy:hud/hide {bar:"momentum"}
execute if score #vis hud_v matches 1 run tag @s add kandy.hud.momentum
execute if score #vis hud_v matches 1 run function kandy:hud/b/momentum with storage kandy:hud
