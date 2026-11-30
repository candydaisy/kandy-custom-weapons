$bossbar add kandy:hud_$(id)_wh_horn ""
scoreboard players operation #s hud_v = @s kandy.cd.charity
scoreboard players add #s hud_v 19
scoreboard players operation #s hud_v /= #20 hud_v
scoreboard players operation #m hud_v = @s kandy.cdmax.charity
execute unless score #m hud_v matches 1.. run scoreboard players set #m hud_v 1
scoreboard players operation #bar hud_v = #m hud_v
scoreboard players operation #bar hud_v -= @s kandy.cd.charity
execute if score #bar hud_v matches ..-1 run scoreboard players set #bar hud_v 0
$bossbar set kandy:hud_$(id)_wh_horn color yellow
$execute store result bossbar kandy:hud_$(id)_wh_horn max run scoreboard players get #m hud_v
$execute store result bossbar kandy:hud_$(id)_wh_horn value run scoreboard players get #bar hud_v
$execute if score @s kandy.cd.charity matches 0 run bossbar set kandy:hud_$(id)_wh_horn name [{"text":"Oathbound Warhorn","color":"#fcd34d"},{"text":" - Gift of Might / Shelter ready","color":"white"}]
$execute if score @s kandy.cd.charity matches 1.. run bossbar set kandy:hud_$(id)_wh_horn name [{"text":"Oathbound Warhorn","color":"#fcd34d"},{"text":" - Gifts ","color":"white"},{"score":{"name":"#s","objective":"hud_v"},"color":"white"},{"text":"s","color":"white"}]
$bossbar set kandy:hud_$(id)_wh_horn players @s
$bossbar set kandy:hud_$(id)_wh_horn visible true
