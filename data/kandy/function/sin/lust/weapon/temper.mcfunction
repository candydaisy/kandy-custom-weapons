# Run as a player atoned by Chastity: take back half of the Desire sprinted since last tick
scoreboard players set #2 lust_tmp 2
scoreboard players operation #d lust_tmp = @s sprint
scoreboard players operation #d lust_tmp -= @s lust_prev
execute unless score #d lust_tmp matches 1.. run return 0
scoreboard players operation #d lust_tmp /= #2 lust_tmp
scoreboard players operation @s sprint -= #d lust_tmp
