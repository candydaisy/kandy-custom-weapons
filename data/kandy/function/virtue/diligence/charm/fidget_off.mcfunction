attribute @s minecraft:attack_speed modifier remove kandy:tinker_fidget
tag @s remove kandy.tnk_fidget
execute if entity @s[tag=kandy.tnk_tired] run effect clear @s minecraft:mining_fatigue
tag @s remove kandy.tnk_tired
