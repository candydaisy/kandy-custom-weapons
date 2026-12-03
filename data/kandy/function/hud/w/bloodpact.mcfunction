scoreboard players set #vis hud_v 0
execute if entity @s[tag=kandy.lust.w] run scoreboard players set #vis hud_v 1
execute if score #vis hud_v matches 0 if entity @s[tag=kandy.hud.bloodhp] run function kandy:hud/hide {bar:"bloodhp"}
execute if score #vis hud_v matches 1 run tag @s add kandy.hud.bloodhp
execute if score #vis hud_v matches 1 run function kandy:hud/b/bloodhp with storage kandy:hud

scoreboard players set #vis hud_v 0
execute if entity @s[tag=kandy.lust.w] run scoreboard players set #vis hud_v 1
execute if entity @s[tag=kandy.lust.wi] if score @s kandy.cd.lust matches 1.. run scoreboard players set #vis hud_v 1
execute if score #vis hud_v matches 0 if entity @s[tag=kandy.hud.lust_embrace] run function kandy:hud/hide {bar:"lust_embrace"}
execute if score #vis hud_v matches 1 run tag @s add kandy.hud.lust_embrace
execute if score #vis hud_v matches 1 run function kandy:hud/b/lust_embrace with storage kandy:hud
