# Run as a player: kandy.vt = tier of the virtue weapon in the main hand, else the offhand (pre-virtue items count as 1)
scoreboard players set @s kandy.vt 1
execute if items entity @s weapon.offhand *[custom_data~{realm:"virtue",type:"weapon",tier:2}] run scoreboard players set @s kandy.vt 2
execute if items entity @s weapon.offhand *[custom_data~{realm:"virtue",type:"weapon",tier:3}] run scoreboard players set @s kandy.vt 3
execute if items entity @s weapon.mainhand *[custom_data~{realm:"virtue",type:"weapon"}] run scoreboard players set @s kandy.vt 1
execute if items entity @s weapon.mainhand *[custom_data~{realm:"virtue",type:"weapon",tier:2}] run scoreboard players set @s kandy.vt 2
execute if items entity @s weapon.mainhand *[custom_data~{realm:"virtue",type:"weapon",tier:3}] run scoreboard players set @s kandy.vt 3
