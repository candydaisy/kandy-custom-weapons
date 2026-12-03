$bossbar add kandy:hud_$(id)_ecl_sing ""
scoreboard players operation #s hud_v = @s kandy.cd.chastity
scoreboard players add #s hud_v 19
scoreboard players operation #s hud_v /= #20 hud_v
scoreboard players operation #m hud_v = @s kandy.cdmax.chastity
execute unless score #m hud_v matches 1.. run scoreboard players set #m hud_v 1
scoreboard players operation #bar hud_v = #m hud_v
scoreboard players operation #bar hud_v -= @s kandy.cd.chastity
execute if score #bar hud_v matches ..-1 run scoreboard players set #bar hud_v 0
$bossbar set kandy:hud_$(id)_ecl_sing color blue
$execute store result bossbar kandy:hud_$(id)_ecl_sing max run scoreboard players get #m hud_v
$execute store result bossbar kandy:hud_$(id)_ecl_sing value run scoreboard players get #bar hud_v
$execute if score @s kandy.cd.chastity matches 0 run bossbar set kandy:hud_$(id)_ecl_sing name [{"text":"Eclipse Longbow","color":"#80deea"},{"text":" - Collapsing Singularity ready","color":"white"}]
$execute if score @s kandy.cd.chastity matches 1.. run bossbar set kandy:hud_$(id)_ecl_sing name [{"text":"Eclipse Longbow","color":"#80deea"},{"text":" - Collapsing Singularity ","color":"white"},{"score":{"name":"#s","objective":"hud_v"},"color":"white"},{"text":"s","color":"white"}]
$bossbar set kandy:hud_$(id)_ecl_sing players @s
$bossbar set kandy:hud_$(id)_ecl_sing visible true
