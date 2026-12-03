scoreboard players set #vis hud_v 0
execute if entity @s[tag=kandy.chastity.w] run scoreboard players set #vis hud_v 1
execute if entity @s[tag=kandy.chastity.wi] if score @s kandy.cd.chastity matches 1.. run scoreboard players set #vis hud_v 1
execute if score #vis hud_v matches 0 if entity @s[tag=kandy.hud.ecl_sing] run function kandy:hud/hide {bar:"ecl_sing"}
execute if score #vis hud_v matches 1 run tag @s add kandy.hud.ecl_sing
execute if score #vis hud_v matches 1 run function kandy:hud/b/ecl_sing with storage kandy:hud

scoreboard players set #vis hud_v 0
execute if entity @s[tag=kandy.chastity.w] run scoreboard players set #vis hud_v 1
execute if entity @s[tag=kandy.chastity.wi] if score @s ecl_warp matches 1.. run scoreboard players set #vis hud_v 1
execute if score #vis hud_v matches 0 if entity @s[tag=kandy.hud.ecl_warp] run function kandy:hud/hide {bar:"ecl_warp"}
execute if score #vis hud_v matches 1 run tag @s add kandy.hud.ecl_warp
execute if score #vis hud_v matches 1 run function kandy:hud/b/ecl_warp with storage kandy:hud
