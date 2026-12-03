scoreboard players set #vis hud_v 0
execute if entity @s[tag=kandy.charm.abyssal_pearl] if score @s pearl_cd matches 1.. run scoreboard players set #vis hud_v 1
execute if score #vis hud_v matches 0 if entity @s[tag=kandy.hud.pearl_dash] run function kandy:hud/hide {bar:"pearl_dash"}
execute if score #vis hud_v matches 1 run tag @s add kandy.hud.pearl_dash
execute if score #vis hud_v matches 1 run function kandy:hud/b/pearl_dash with storage kandy:hud
