# Run at a victim: arc to the 2 nearest other creatures within 6 blocks (4 at tier 3, #wt tem_tmp)
tag @s add kandy.tem_src
particle minecraft:electric_spark ~ ~1 ~ 0.3 0.5 0.3 0.1 8
execute unless score #wt tem_tmp matches 3.. run tag @e[distance=0.01..6,type=!#kandy:unpullable,tag=!kandy.tem_wielder,tag=!kandy.immune,tag=!kandy.victim,tag=!kandy.tem_zapped,sort=nearest,limit=2] add kandy.tem_next
# Tier 3: the spark reaches 4
execute if score #wt tem_tmp matches 3.. run tag @e[distance=0.01..6,type=!#kandy:unpullable,tag=!kandy.tem_wielder,tag=!kandy.immune,tag=!kandy.victim,tag=!kandy.tem_zapped,sort=nearest,limit=4] add kandy.tem_next
execute as @e[tag=kandy.tem_next] at @s run function kandy:virtue/diligence/weapon/zap
tag @e[tag=kandy.tem_next] add kandy.tem_zapped
tag @e[tag=kandy.tem_next] remove kandy.tem_next
tag @s remove kandy.tem_src
