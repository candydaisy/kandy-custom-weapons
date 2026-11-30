# shortcut: every new orb near the horn counts, not only mob kills; tag orbs at death instead if that matters
tag @s add kandy.wh_orb
execute store result score #v wh_tmp run data get entity @s Value
scoreboard players operation #v wh_tmp *= #3 wh_tmp
scoreboard players add #v wh_tmp 1
scoreboard players operation #v wh_tmp /= #2 wh_tmp
execute store result entity @s Value int 1 run scoreboard players get #v wh_tmp
