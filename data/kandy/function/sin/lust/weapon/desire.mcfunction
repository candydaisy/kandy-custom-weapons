# Desire drains when you stop sprinting, and caps at 1000
# Chastity's tax: Desire builds at half speed
execute as @a[tag=kandy.atonement.lust] run function kandy:sin/lust/weapon/temper
execute as @a[scores={sprint=1..}] run scoreboard players remove @s sprint 11
execute as @a[scores={sprint=..-1}] run scoreboard players set @s sprint 0
execute as @a[scores={sprint=1000..}] run scoreboard players set @s sprint 1000
execute as @a run scoreboard players operation @s lust_prev = @s sprint
