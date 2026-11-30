# Advancement reward: the player took damage. Through the Sacred Veil, a flash of white light blinds the attacker for 2s
advancement revoke @s only kandy:virtue/chastity/hurt
execute unless entity @s[tag=kandy.ecl_veil] run return 0
execute on attacker run effect give @s minecraft:blindness 2 0
execute on attacker at @s run particle minecraft:end_rod ~ ~1.5 ~ 0.2 0.2 0.2 0.3 20
execute at @s run playsound minecraft:block.glass.break player @a[distance=..16] ~ ~ ~ 0.8 2
