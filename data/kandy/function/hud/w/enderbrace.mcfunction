scoreboard players set #vis hud_v 0
execute if entity @s[tag=kandy.charm.enderbrace] if score @s ebr_cd matches 1.. run scoreboard players set #vis hud_v 1
execute if score #vis hud_v matches 0 if entity @s[tag=kandy.hud.ebr_blink] run function kandy:hud/hide {bar:"ebr_blink"}
execute if score #vis hud_v matches 1 run tag @s add kandy.hud.ebr_blink
execute if score #vis hud_v matches 1 run function kandy:hud/b/ebr_blink with storage kandy:hud
