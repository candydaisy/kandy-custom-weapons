# Run as a creature struck by the mace: Grounded (the timer is set by the hit)
tag @s add kandy.hum_grounded
attribute @s minecraft:jump_strength modifier add kandy:grounded -1 add_multiplied_total
effect clear @s minecraft:levitation
execute at @s run playsound minecraft:block.beacon.deactivate player @a[distance=..16] ~ ~ ~ 0.6 0.6
