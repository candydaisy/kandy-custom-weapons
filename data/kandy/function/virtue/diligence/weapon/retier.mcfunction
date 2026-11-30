# function kandy:virtue/diligence/weapon/retier {tier:2,slot:"weapon.mainhand"}: raise the held pike's tier, reset its progress, rewrite its lore
function kandy:virtue/diligence/weapon/stamp with storage kandy:virtue up
$title @s actionbar {text:"Your Diligence deepens: Tier $(tier)",color:"#9ca3af",bold:true}
playsound minecraft:item.trident.riptide_1 player @a[distance=..16] ~ ~ ~ 1 1.2
playsound minecraft:block.anvil.use player @s ~ ~ ~ 0.6 1.6
particle minecraft:electric_spark ~ ~1 ~ 0.5 0.8 0.5 0.1 30
