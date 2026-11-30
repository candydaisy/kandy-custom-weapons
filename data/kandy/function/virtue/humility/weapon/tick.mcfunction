# Pre-virtue maces pick up the Humility item data the first time they're held
execute as @a[tag=kandy.humility.w] if items entity @s weapon.mainhand *[custom_data~{ability:"Gravity"}] unless items entity @s weapon.mainhand *[custom_data~{virtue:"humility"}] run function kandy:virtue/humility/weapon/stamp {tier:1,slot:"weapon.mainhand"}

# Slams queued by hits land
execute as @e[tag=kandy.grav_slam] at @s run function kandy:virtue/humility/weapon/slam

# Event Horizon: hold Sneak for 1s with the mace in hand (kandy.cd.humility counts down in virtue/tick, right after this)
execute as @a[tag=kandy.humility.w,scores={kandy.cd.humility=1}] at @s run playsound minecraft:block.beacon.power_select player @s ~ ~ ~ 0.4 0.8
scoreboard players add @a grav_vtx 0
execute as @a[tag=kandy.humility.w] run function kandy:virtue/humility/weapon/input
scoreboard players set @a[tag=!kandy.humility.w] grav_snk 0
# Putting the mace away ends it early
execute as @a[scores={grav_vtx=1..}] unless entity @s[tag=kandy.humility.w] run function kandy:virtue/humility/weapon/vortex_end
effect give @a[scores={grav_vtx=1..}] minecraft:slowness 1 5 true
execute as @a[scores={grav_vtx=1..}] at @s run function kandy:virtue/humility/weapon/vortex
scoreboard players remove @a[scores={grav_vtx=2..}] grav_vtx 1
execute as @a[scores={grav_vtx=1}] run function kandy:virtue/humility/weapon/vortex_end

# Lowly Stance: sneaking with the mace in hand gives +2 armor toughness
execute as @a[tag=kandy.humility.w,predicate=kandy:sneaking,tag=!kandy.hum_bow] run function kandy:virtue/humility/weapon/bow
execute as @a[tag=kandy.hum_bow] unless entity @s[tag=kandy.humility.w,predicate=kandy:sneaking] run function kandy:virtue/humility/weapon/unbow

# Earthbound: the Grounded can't levitate (which also stops a Dragoon Leap) or jump (attribute, set in ground)
# shortcut: Elytra flight isn't stopped; add a gliding predicate + tp down if it matters in PvP
execute as @e[tag=kandy.hum_grounded] run effect clear @s minecraft:levitation
execute as @e[scores={hum_gr=1}] run function kandy:virtue/humility/weapon/unground
scoreboard players remove @e[scores={hum_gr=1..}] hum_gr 1

# Hits drag foes toward the nearest mace carrier, stopping at walls
execute as @e[scores={grav_pull=1..}] at @s if entity @p[tag=kandy.humility.wi,distance=..15] facing entity @p[tag=kandy.humility.wi,distance=..15] eyes rotated ~ 0 if block ^ ^ ^0.5 #kandy:passable if block ^ ^1 ^0.5 #kandy:passable run tp @s ^ ^ ^0.05
scoreboard players remove @e[scores={grav_pull=1..}] grav_pull 1

# Visuals: terracotta dust and ash
execute as @a[scores={grav_vtx=1..}] at @s run particle minecraft:dust{color:[0.8,0.7,0.5],scale:1.5} ~ ~1 ~ 3 1 3 0 10 normal
execute as @a[scores={grav_vtx=1..}] at @s run particle minecraft:ash ~ ~1 ~ 3 1.5 3 0 12 normal
execute as @a[scores={grav_vtx=1..}] at @s run playsound minecraft:block.beacon.ambient player @s ~ ~ ~ 0.3 0.6
execute as @e[scores={grav_pull=1..}] at @s run particle minecraft:falling_dust{block_state:{id:"minecraft:terracotta"}} ~ ~1 ~ 0.3 0.8 0.3 0.05 3
execute as @e[tag=kandy.hum_grounded] at @s run particle minecraft:dust{color:[0.8,0.7,0.5],scale:1.0} ~ ~0.1 ~ 0.3 0 0.3 0 2
