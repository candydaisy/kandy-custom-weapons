# Run as and at a Coil carrier whose Static just went off
scoreboard players set @s stc_static 0
playsound minecraft:entity.lightning_bolt.thunder player @a[distance=..16] ~ ~ ~ 0.4 1.8
particle minecraft:cloud ~ ~1 ~ 0.4 0.5 0.4 0.02 10
particle minecraft:dust{color:[0.2,0.6,0.9],scale:1.2} ~ ~1 ~ 0.5 0.6 0.5 0 15
# Unshakable Foundation: the calm spreads, Absorption II for 10s to you and teammates within 16 blocks
execute unless entity @s[tag=kandy.patience.set] run return 0
function kandy:team/tag_allies {r:16}
tag @s add kandy.ally
effect give @a[tag=kandy.ally] minecraft:absorption 10 1
scoreboard players set @a[tag=kandy.ally] kandy.vgift 200
playsound minecraft:block.conduit.activate player @a[distance=..16] ~ ~ ~ 1 1.2
tag @a remove kandy.ally
