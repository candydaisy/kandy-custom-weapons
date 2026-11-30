# Run as a Rosary carrier: a modifier that brings max health down to 20 if anything raised it
attribute @s minecraft:max_health modifier remove kandy:ascetic_cap
execute store result score #m asc_tmp run attribute @s minecraft:max_health get 10
execute if score #m asc_tmp matches ..200 run return 0
scoreboard players remove #m asc_tmp 200
execute store result storage kandy:virtue asc.amt double -0.1 run scoreboard players get #m asc_tmp
function kandy:virtue/temperance/charm/cap_apply with storage kandy:virtue asc
