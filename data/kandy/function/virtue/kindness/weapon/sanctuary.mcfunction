# Sanctuary: 10s (14s at tier 3), 30s cooldown. The tier is kept for the aura
execute if score @s lb_scd matches 1.. run return run playsound minecraft:block.note_block.bass player @s ~ ~ ~ 0.6 0.6
function kandy:virtue/tier
scoreboard players operation @s lb_t = @s kandy.vt
scoreboard players set @s lb_scd 600
scoreboard players set @s lb_sa 200
execute if score @s lb_t matches 3 run scoreboard players set @s lb_sa 280
# Living Garden (Whistle carried): two spirit wolves guard the garden while it lasts
execute if entity @s[tag=kandy.kindness.set] run function kandy:virtue/kindness/weapon/spirits
playsound minecraft:block.flowering_azalea.break player @a[distance=..16] ~ ~ ~ 1 0.8
playsound minecraft:block.beacon.activate player @a[distance=..16] ~ ~ ~ 1 1.6
