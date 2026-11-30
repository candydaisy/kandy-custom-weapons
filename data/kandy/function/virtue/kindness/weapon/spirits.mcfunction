# Run as and at a Sanctuary caster: two tamed spirit wolves, gone when the Sanctuary ends
summon minecraft:wolf ^1 ^ ^1 {Tags:["kandy.lb_spirit","kandy.lb_new"],PersistenceRequired:1b,Glowing:1b,CustomName:{text:"Garden Spirit",color:"#95d5b2"}}
summon minecraft:wolf ^-1 ^ ^1 {Tags:["kandy.lb_spirit","kandy.lb_new"],PersistenceRequired:1b,Glowing:1b,CustomName:{text:"Garden Spirit",color:"#95d5b2"}}
data modify entity @n[type=minecraft:wolf,tag=kandy.lb_new] Owner set from entity @s UUID
data modify entity @e[type=minecraft:wolf,tag=kandy.lb_new,sort=furthest,limit=1] Owner set from entity @s UUID
scoreboard players operation @e[type=minecraft:wolf,tag=kandy.lb_new] lb_sa = @s lb_sa
effect give @e[type=minecraft:wolf,tag=kandy.lb_new] minecraft:resistance 20 1 true
tag @e[type=minecraft:wolf,tag=kandy.lb_new] remove kandy.lb_new
particle minecraft:cherry_leaves ~ ~1 ~ 1 0.5 1 0 30
