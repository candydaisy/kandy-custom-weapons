# function kandy:virtue/kindness/weapon/retier {tier:2,slot:"weapon.mainhand"}: raise the held staff's tier, reset its progress, rewrite its lore
function kandy:virtue/kindness/weapon/stamp with storage kandy:virtue up
$title @s actionbar {text:"Your Kindness deepens: Tier $(tier)",color:"#95d5b2",bold:true}
playsound minecraft:block.flowering_azalea.break player @a[distance=..16] ~ ~ ~ 1 1.2
playsound minecraft:block.anvil.use player @s ~ ~ ~ 0.6 0.6
particle minecraft:heart ~ ~1 ~ 0.5 0.8 0.5 0 12
