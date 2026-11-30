# Run as and at the puller: an airborne foe was dragged down
# A deed on a tier 1 mace (tier 2 after 15)
execute if entity @s[tag=kandy.humility.w] run function kandy:virtue/tier
execute if entity @s[tag=kandy.humility.w] if score @s kandy.vt matches 1 run function kandy:virtue/deed {virtue:"humility",need:15,what:"foes pulled from the air",name:"Humility",color:"#d7ccc8"}
# Down to Earth (Humble Stone carried): you and teammates within 8 blocks get Resistance II for 4s (III at tier 3)
execute if entity @s[tag=kandy.humility.set] run function kandy:virtue/humility/weapon/shelter
playsound minecraft:block.heavy_core.fall player @a[distance=..16] ~ ~ ~ 1 0.7
