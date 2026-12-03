scoreboard players set #vis hud_v 0
execute if entity @s[tag=kandy.diligence.c] if score @s tnk_act matches 1.. run scoreboard players set #vis hud_v 1
execute if entity @s[tag=kandy.diligence.c] if score @s tnk_cd matches 1.. run scoreboard players set #vis hud_v 1
execute if score #vis hud_v matches 0 if entity @s[tag=kandy.hud.tnk_sharp] run function kandy:hud/hide {bar:"tnk_sharp"}
execute if score #vis hud_v matches 1 run tag @s add kandy.hud.tnk_sharp
execute if score #vis hud_v matches 1 run function kandy:hud/b/tnk_sharp with storage kandy:hud
