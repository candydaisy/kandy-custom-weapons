# Desire drains when you stop running, and caps at 1000
execute as @a[tag=kandy.lust.wi] run function kandy:sin/lust/weapon/run
scoreboard players set @a lust_walk 0
# Chastity's tax: Desire builds at half speed
execute as @a[tag=kandy.atonement.lust] run function kandy:sin/lust/weapon/temper
# No drain for a moment after a charged hit (lust_grace, set in hit)
execute as @a[scores={sprint=1..}] unless score @s lust_grace matches 1.. run scoreboard players remove @s sprint 11
scoreboard players remove @a[scores={lust_grace=1..}] lust_grace 1
execute as @a[scores={sprint=..-1}] run scoreboard players set @s sprint 0
execute as @a[scores={sprint=1000..}] run scoreboard players set @s sprint 1000
execute as @a run scoreboard players operation @s lust_prev = @s sprint
