# function kandy:virtue/humility/weapon/retier {tier:2,slot:"weapon.mainhand"}: raise the held mace's tier, reset its progress, rewrite its lore
function kandy:virtue/humility/weapon/stamp with storage kandy:virtue up
$title @s actionbar {text:"Your Humility deepens: Tier $(tier)",color:"#d7ccc8",bold:true}
playsound minecraft:block.heavy_core.fall player @a[distance=..16] ~ ~ ~ 1 0.6
playsound minecraft:block.anvil.use player @s ~ ~ ~ 0.6 0.6
particle minecraft:dust{color:[0.84,0.8,0.78],scale:1.5} ~ ~1 ~ 0.5 0.8 0.5 0 30
