scoreboard players set #vis hud_v 0
execute if entity @s[tag=kandy.kindness.c] if score @s bst_cd matches 1.. run scoreboard players set #vis hud_v 1
execute if score #vis hud_v matches 0 if entity @s[tag=kandy.hud.bst_recall] run function kandy:hud/hide {bar:"bst_recall"}
execute if score #vis hud_v matches 1 run tag @s add kandy.hud.bst_recall
execute if score #vis hud_v matches 1 run function kandy:hud/b/bst_recall with storage kandy:hud
