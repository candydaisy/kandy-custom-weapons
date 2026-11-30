# function kandy:virtue/charity/weapon/retier {tier:2,slot:"weapon.offhand"}: raise the held horn's tier, reset its progress, rewrite its lore
function kandy:virtue/charity/weapon/stamp with storage kandy:virtue up
$title @s actionbar {text:"Your Charity deepens: Tier $(tier)",color:"#fcd34d",bold:true}
playsound minecraft:item.goat_horn.sound.1 player @a[distance=..16] ~ ~ ~ 0.6 1.4
playsound minecraft:block.anvil.use player @s ~ ~ ~ 0.6 0.6
particle minecraft:dust{color:[1.0,0.88,0.3],scale:1.5} ~ ~1 ~ 0.5 0.8 0.5 0 30
