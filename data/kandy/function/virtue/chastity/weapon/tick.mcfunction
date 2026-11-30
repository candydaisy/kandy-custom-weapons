# Pre-virtue bows pick up the Chastity item data the first time they're held
execute as @a[tag=kandy.chastity.w] if items entity @s weapon.mainhand *[custom_data~{ability:"Eclipse"}] unless items entity @s weapon.mainhand *[custom_data~{virtue:"chastity"}] run function kandy:virtue/chastity/weapon/stamp {tier:1,slot:"weapon.mainhand"}

scoreboard players add @a ecl_warp 0
# Singularity ready again (kandy.cd.chastity counts down in virtue/tick, right after this)
execute as @a[scores={kandy.cd.chastity=1},tag=kandy.chastity.wi] at @s run playsound minecraft:block.respawn_anchor.charge player @s ~ ~ ~ 0.5 1.6
scoreboard players remove @a[scores={ecl_warp=1..}] ecl_warp 1

# Sealed: inside a Repelling Singularity (refreshed by the ward each tick), or silenced after one at tier 3. sin/active refuses them
tag @a remove kandy.sealed
tag @a[scores={ecl_sil=1..}] add kandy.sealed
scoreboard players remove @a[scores={ecl_sil=1..}] ecl_sil 1

# Untouchable Sanctum: bow in hand, foes sprinting at you within 5 blocks are thrown back 2 blocks and slowed
scoreboard players remove @a[scores={ecl_push=1..}] ecl_push 1
execute as @a[tag=kandy.chastity.w] at @s run function kandy:virtue/chastity/weapon/sanctum

# New arrows: pick out the ones fired from an Eclipse Longbow
execute as @e[type=#minecraft:arrows,tag=!ecl.checked] run function kandy:virtue/chastity/weapon/check_arrow

# Void trail while flying; landed arrows stay warp targets for 3s, then drop out
execute as @e[type=#minecraft:arrows,tag=ecl.arrow,nbt={inGround:1b}] if data entity @s {life:60s} run tag @s remove ecl.arrow
execute as @e[type=#minecraft:arrows,tag=ecl.arrow,nbt={inGround:0b}] at @s run particle minecraft:portal ~ ~ ~ 0.05 0.05 0.05 0.2 3
execute as @e[type=#minecraft:arrows,tag=ecl.arrow,nbt={inGround:0b}] at @s run particle minecraft:witch ~ ~ ~ 0 0 0 0 1
execute as @e[type=#minecraft:arrows,tag=ecl.singular] at @s run particle minecraft:reverse_portal ~ ~ ~ 0.1 0.1 0.1 0.02 6

execute as @e[type=marker,tag=ecl.tracker] at @s run function kandy:virtue/chastity/weapon/track
execute as @e[type=marker,tag=ecl.vortex] at @s run function kandy:virtue/chastity/weapon/ward

execute as @a[tag=kandy.chastity.wi] run function kandy:virtue/chastity/weapon/warp_input
execute as @a[tag=kandy.chastity.wi] at @s run function kandy:virtue/chastity/weapon/status

tag @e[tag=ecl.recent] remove ecl.recent
