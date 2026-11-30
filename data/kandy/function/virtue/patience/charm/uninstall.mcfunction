advancement revoke @a only kandy:virtue/patience/hit
advancement revoke @a only kandy:virtue/patience/struck
execute as @a run attribute @s minecraft:knockback_resistance modifier remove kandy:unshakable
tag @a remove kandy.stc_firm
scoreboard objectives remove stc_walk
scoreboard objectives remove stc_crouch
scoreboard objectives remove stc_acc
scoreboard objectives remove stc_static
scoreboard objectives remove stc_last
scoreboard objectives remove stc_tmp
# Left over from before the virtues
scoreboard objectives remove stc_cm
scoreboard objectives remove stc_idle
scoreboard objectives remove stc_storm
