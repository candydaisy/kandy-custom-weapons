# Active: Event Horizon. For 4s, everything within 8 blocks (10 from tier 2) is dragged down to earth and toward you.
# The 20s cooldown starts when it ends. The tier is kept for the pull
function kandy:virtue/tier
scoreboard players operation @s hum_t = @s kandy.vt
# 81 so the last of the 80 pull ticks runs before the end check
scoreboard players set @s grav_vtx 81
playsound minecraft:block.respawn_anchor.charge player @a[distance=..16] ~ ~ ~ 1 0.6
playsound minecraft:block.beacon.deactivate player @a[distance=..16] ~ ~ ~ 1 0.6
particle minecraft:dust{color:[0.8,0.7,0.5],scale:2.0} ~ ~1 ~ 2 1 2 0 60 normal
return 1
