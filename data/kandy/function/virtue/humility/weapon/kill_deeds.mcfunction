# Run as a tier 2 wielder: a victim this hit killed, whose max health was above your health, is a deed
execute store result score #me hum_tmp run data get entity @s Health 10
execute as @e[tag=kandy.victim,nbt={Health:0.0f}] store result score @s hum_tmp run attribute @s minecraft:max_health get 10
execute as @e[tag=kandy.victim,nbt={Health:0.0f}] if score @s hum_tmp > #me hum_tmp run tag @s add kandy.hum_mighty
execute if entity @e[tag=kandy.hum_mighty] run function kandy:virtue/deed {virtue:"humility",need:20,what:"mightier foes felled",name:"Humility",color:"#d7ccc8"}
tag @e[tag=kandy.hum_mighty] remove kandy.hum_mighty
