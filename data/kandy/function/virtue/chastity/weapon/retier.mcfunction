# function kandy:virtue/chastity/weapon/retier {tier:2,slot:"weapon.mainhand"}: raise the held bow's tier, reset its progress, rewrite its lore
function kandy:virtue/chastity/weapon/stamp with storage kandy:virtue up
$title @s actionbar {text:"Your Chastity deepens: Tier $(tier)",color:"#80deea",bold:true}
playsound minecraft:entity.illusioner.cast_spell player @a[distance=..16] ~ ~ ~ 0.8 1.4
playsound minecraft:block.anvil.use player @s ~ ~ ~ 0.6 0.6
particle minecraft:end_rod ~ ~1 ~ 0.5 0.8 0.5 0.05 30
