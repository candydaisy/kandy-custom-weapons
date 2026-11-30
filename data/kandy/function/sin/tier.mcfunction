# Run as a player: kandy.wt = tier of the sin weapon in the main hand, else the offhand (pre-revamp items count as 1); virtue weapons are skipped
scoreboard players set @s kandy.wt 1
execute if items entity @s weapon.offhand *[custom_data~{type:"weapon",tier:2},!custom_data~{realm:"virtue"}] run scoreboard players set @s kandy.wt 2
execute if items entity @s weapon.offhand *[custom_data~{type:"weapon",tier:3},!custom_data~{realm:"virtue"}] run scoreboard players set @s kandy.wt 3
execute if items entity @s weapon.mainhand *[custom_data~{type:"weapon"},!custom_data~{realm:"virtue"}] run scoreboard players set @s kandy.wt 1
execute if items entity @s weapon.mainhand *[custom_data~{type:"weapon",tier:2},!custom_data~{realm:"virtue"}] run scoreboard players set @s kandy.wt 2
execute if items entity @s weapon.mainhand *[custom_data~{type:"weapon",tier:3},!custom_data~{realm:"virtue"}] run scoreboard players set @s kandy.wt 3
