# Give every player scores to compare against
scoreboard players add @a pyro_heat 0
scoreboard players add @a pyro_od 0
# Patience's wait: ticks of steady fighting (a 5s lull resets it, in weapon/hit)
scoreboard players add @a pyro_last 1
scoreboard players add @a pyro_cmb 1

# Heat never cools down on its own; it's only spent when Overdrive ends
scoreboard players set @a[scores={pyro_heat=..-1}] pyro_heat 0

# Overdrive burns out and the heat is spent
execute as @a[scores={pyro_od=1}] at @s run playsound minecraft:block.fire.extinguish player @s ~ ~ ~ 1 0.8
scoreboard players set @a[scores={pyro_od=1}] pyro_heat 0
# Atoned by Patience: no Overheat
# Overheat: Slowness and Mining Fatigue, and the cleaver's Fire Resistance stops. 4s, or 6s and set ablaze at tier 3
effect give @a[scores={pyro_od=1},tag=!kandy.wrath.t3,tag=!kandy.atonement.wrath] minecraft:slowness 4 0 true
effect give @a[scores={pyro_od=1},tag=!kandy.wrath.t3,tag=!kandy.atonement.wrath] minecraft:mining_fatigue 4 0 true
scoreboard players set @a[scores={pyro_od=1},tag=!kandy.wrath.t3,tag=!kandy.atonement.wrath] pyro_oh 80
effect give @a[scores={pyro_od=1},tag=kandy.wrath.t3,tag=!kandy.atonement.wrath] minecraft:slowness 6 0 true
effect give @a[scores={pyro_od=1},tag=kandy.wrath.t3,tag=!kandy.atonement.wrath] minecraft:mining_fatigue 6 0 true
scoreboard players set @a[scores={pyro_od=1},tag=kandy.wrath.t3,tag=!kandy.atonement.wrath] pyro_oh 120
execute as @a[scores={pyro_od=1},tag=kandy.wrath.t3,tag=!kandy.atonement.wrath] at @s if block ~ ~ ~ minecraft:air unless block ~ ~-1 ~ #kandy:passable run setblock ~ ~ ~ minecraft:fire
tag @a[scores={pyro_od=1}] remove kandy.wrath.t3
scoreboard players add @a pyro_oh 0
scoreboard players remove @a[scores={pyro_oh=1..}] pyro_oh 1
scoreboard players remove @a[scores={pyro_od=1..}] pyro_od 1

# Fissure ready again (kandy.cd.wrath counts down in sin/tick, right after this)
execute as @a[scores={kandy.cd.wrath=1},tag=kandy.wrath.w] at @s run playsound minecraft:block.fire.ambient player @s ~ ~ ~ 1 1.5

# Melt Armor wears off
scoreboard players remove @e[scores={pyro_melt=1..}] pyro_melt 1
execute as @e[scores={pyro_melt=0}] run attribute @s minecraft:armor modifier remove kandy:melt
scoreboard players reset @e[scores={pyro_melt=0}] pyro_melt
