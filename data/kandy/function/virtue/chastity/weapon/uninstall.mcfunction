kill @e[type=marker,tag=ecl.tracker]
kill @e[type=marker,tag=ecl.vortex]
tag @e[type=#minecraft:arrows] remove ecl.arrow
tag @e[type=#minecraft:arrows] remove ecl.singular
tag @e[type=#minecraft:arrows] remove ecl.checked
scoreboard objectives remove ecl_cd
scoreboard objectives remove ecl_t
scoreboard objectives remove ecl_sil
scoreboard objectives remove ecl_push
scoreboard objectives remove ecl_hp
tag @a remove kandy.sealed
tag @a remove kandy.ecl_veil
advancement revoke @a only kandy:virtue/chastity/hurt
scoreboard objectives remove ecl_warp
scoreboard objectives remove ecl_sneak
scoreboard objectives remove ecl_id
scoreboard objectives remove ecl_pid
scoreboard objectives remove ecl_life
scoreboard objectives remove ecl_tmp
data remove storage kandy:eclipse me
data remove storage kandy:eclipse cmp
data remove storage kandy:eclipse owner
scoreboard objectives remove ecl_n
scoreboard objectives remove ecl_ws
scoreboard objectives remove ecl_ss
advancement revoke @a only kandy:virtue/chastity/hit
