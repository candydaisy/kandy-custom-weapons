# Pre-virtue pikes pick up the Diligence item data the first time they're held
execute as @a[tag=kandy.diligence.w] if items entity @s weapon.mainhand *[custom_data~{ability:"Tempest"}] unless items entity @s weapon.mainhand *[custom_data~{virtue:"diligence"}] run function kandy:virtue/diligence/weapon/stamp {tier:1,slot:"weapon.mainhand"}

scoreboard players add @a[tag=kandy.diligence.w] tem_scd 0
# In a fight: 5s after your last hit (for Gale Surge deeds)
scoreboard players remove @a[scores={tem_cmb=1..}] tem_cmb 1
scoreboard players remove @a[scores={tem_scd=1..}] tem_scd 1
execute as @a[tag=kandy.diligence.w,scores={tem_scd=1}] at @s run playsound minecraft:block.beacon.power_select player @s ~ ~ ~ 0.4 2

# Mark thrown Tempest Pikes so their hits chain and Skyward Wrath can find them
execute as @e[type=trident,tag=!kandy.tem_seen] run function kandy:virtue/diligence/weapon/tag_proj
execute as @e[type=trident,tag=kandy.tem_proj,nbt={inGround:0b}] at @s run particle minecraft:electric_spark ~ ~ ~ 0.1 0.1 0.1 0.02 2

# Gale Surge: press Jump again while airborne
execute as @a[tag=kandy.diligence.w] run function kandy:virtue/diligence/weapon/input
scoreboard players set @a[tag=!kandy.diligence.w] tem_prev 1

# Unceasing Momentum
execute as @a[tag=kandy.diligence.w] at @s run function kandy:virtue/diligence/weapon/momentum
execute as @a[tag=!kandy.diligence.w,scores={tem_mom=1..}] run function kandy:virtue/diligence/weapon/momentum_reset

# No fall damage after a Gale Surge until you land
scoreboard players remove @a[scores={tem_fall=1..}] tem_fall 1
execute as @a[tag=kandy.tem_nofall,scores={tem_fall=..0}] if predicate kandy:tempest_grounded run function kandy:virtue/diligence/weapon/landed

# Skyward Wrath strikes charging on the ground
execute as @e[type=marker,tag=kandy.tem_strike] at @s run function kandy:virtue/diligence/weapon/strike_tick

function kandy:virtue/diligence/weapon/visual
