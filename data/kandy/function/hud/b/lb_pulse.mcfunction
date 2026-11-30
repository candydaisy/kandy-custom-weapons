$bossbar add kandy:hud_$(id)_lb_pulse ""
scoreboard players add @s kandy.cd.kindness 0
scoreboard players operation #s hud_v = @s kandy.cd.kindness
scoreboard players add #s hud_v 19
scoreboard players operation #s hud_v /= #20 hud_v
scoreboard players set #bar hud_v 240
scoreboard players operation #bar hud_v -= @s kandy.cd.kindness
$bossbar set kandy:hud_$(id)_lb_pulse color pink
$bossbar set kandy:hud_$(id)_lb_pulse max 240
$execute store result bossbar kandy:hud_$(id)_lb_pulse value run scoreboard players get #bar hud_v
$execute if score @s kandy.cd.kindness matches 0 run bossbar set kandy:hud_$(id)_lb_pulse name [{"text":"Lifebloom Staff","color":"#95d5b2"},{"text":" - Mending Pulse ready","color":"white"}]
$execute if score @s kandy.cd.kindness matches 1.. run bossbar set kandy:hud_$(id)_lb_pulse name [{"text":"Lifebloom Staff","color":"#95d5b2"},{"text":" - Mending Pulse ","color":"white"},{"score":{"name":"#s","objective":"hud_v"},"color":"white"},{"text":"s","color":"white"}]
$bossbar set kandy:hud_$(id)_lb_pulse players @s
$bossbar set kandy:hud_$(id)_lb_pulse visible true
