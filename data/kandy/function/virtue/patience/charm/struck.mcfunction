# Advancement reward: something struck this player. At 50%+ Static the Coil answers: 2 lightning damage, +1 per 25% stored
# (up to 6), and the attacker is thrown back
advancement revoke @s only kandy:virtue/patience/struck
execute unless entity @s[tag=kandy.patience.c,scores={stc_static=50..}] run return 0
scoreboard players operation #d stc_tmp = @s stc_static
scoreboard players operation #d stc_tmp /= #25 stc_tmp
scoreboard players add #d stc_tmp 2
execute store result storage kandy:virtue stc.amt int 1 run scoreboard players get #d stc_tmp
tag @s add kandy.stc_busy
execute on attacker run function kandy:virtue/patience/charm/arc with storage kandy:virtue stc
tag @s remove kandy.stc_busy
function kandy:virtue/patience/charm/discharged
