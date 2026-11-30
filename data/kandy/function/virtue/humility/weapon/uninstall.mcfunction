execute as @e[tag=kandy.hum_grounded] run function kandy:virtue/humility/weapon/unground
execute as @a[tag=kandy.hum_bow] run function kandy:virtue/humility/weapon/unbow
tag @e remove kandy.grav_slam
tag @e remove kandy.hum_downed
scoreboard objectives remove grav_pull
scoreboard objectives remove grav_vtx
scoreboard objectives remove grav_snk
scoreboard objectives remove hum_gr
scoreboard objectives remove hum_t
scoreboard objectives remove hum_tmp
# Left over from before the virtues
scoreboard objectives remove grav_cd
scoreboard objectives remove grav_prev
scoreboard objectives remove grav_hit
advancement revoke @a only kandy:virtue/humility/hit
