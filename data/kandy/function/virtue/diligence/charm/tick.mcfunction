# Workman's Burden: idle for 1s, -10% attack speed; still for 4s, Mining Fatigue until you move
execute as @a[tag=kandy.diligence.c] run function kandy:virtue/diligence/charm/idle
execute as @a[tag=kandy.tnk_fidget,tag=!kandy.diligence.c] run function kandy:virtue/diligence/charm/fidget_off

# Field Mending: every 5s, +1 durability on a damaged, breakable main-hand item
scoreboard players add @a[tag=kandy.diligence.c] tnk_mend 1
scoreboard players set @a[tag=!kandy.diligence.c] tnk_mend 0
execute as @a[scores={tnk_mend=100..}] if items entity @s weapon.mainhand *[minecraft:damage~{damage:{min:1}},!minecraft:unbreakable] run function kandy:virtue/diligence/charm/mend
scoreboard players set @a[scores={tnk_mend=100..}] tnk_mend 0

# Sharpen: timers, and the edge wears off when the 20s run out
execute as @a[scores={tnk_act=1}] run attribute @s minecraft:attack_damage modifier remove kandy:tinker_edge
execute as @a[scores={tnk_act=1}] at @s run playsound minecraft:block.grindstone.use player @s ~ ~ ~ 0.4 0.6
scoreboard players remove @a[scores={tnk_act=1..}] tnk_act 1
execute as @a[scores={tnk_cd=1},tag=kandy.diligence.c] at @s run playsound minecraft:block.anvil.use player @s ~ ~ ~ 0.3 1.8
scoreboard players remove @a[scores={tnk_cd=1..}] tnk_cd 1
execute as @a[tag=kandy.diligence.c] run function kandy:virtue/diligence/charm/still
scoreboard players set @a[tag=!kandy.diligence.c] tnk_still 0
