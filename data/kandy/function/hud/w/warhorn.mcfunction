scoreboard players set #vis hud_v 0
execute if entity @s[tag=kandy.charity.w] run scoreboard players set #vis hud_v 1
execute if entity @s[tag=kandy.charity.wi] if score @s kandy.cd.charity matches 1.. run scoreboard players set #vis hud_v 1
$execute if score #vis hud_v matches 0 run bossbar set kandy:hud_$(id)_wh_horn visible false
execute if score #vis hud_v matches 1 run function kandy:hud/b/wh_horn with storage kandy:hud
