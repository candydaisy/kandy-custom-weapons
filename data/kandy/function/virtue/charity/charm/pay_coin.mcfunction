# Plain items only, so the Sigil itself (an emerald) is never taken
$scoreboard players operation @s $(acc) -= #per mer_t
$execute store success score #ok mer_t run clear @s minecraft:$(item)[!minecraft:custom_data] 1
$execute if score #ok mer_t matches 1 run give @r[tag=kandy.ally] minecraft:$(item) 1
execute if score #ok mer_t matches 1 run function kandy:virtue/charity/charm/paid
