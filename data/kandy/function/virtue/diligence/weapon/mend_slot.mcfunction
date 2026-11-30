# function kandy:virtue/diligence/weapon/mend_slot {slot:"armor.head",path:"head"}
$execute unless items entity @s $(slot) *[minecraft:damage~{damage:{min:1}},!minecraft:unbreakable] run return 0
$execute store result score #d tem_tmp run data get entity @s equipment.$(path).components."minecraft:damage"
scoreboard players remove #d tem_tmp 5
execute if score #d tem_tmp matches ..-1 run scoreboard players set #d tem_tmp 0
execute store result storage kandy:tempest m.d int 1 run scoreboard players get #d tem_tmp
$data modify storage kandy:tempest m.slot set value "$(slot)"
function kandy:virtue/diligence/weapon/mend_apply with storage kandy:tempest m
scoreboard players add #mended tem_tmp 1
