# Run as a Diligence set holder after a Gale Surge: each damaged armor piece mends 5 (counted in #mended tem_tmp)
# shortcut: armor only; carried weapons aren't touched (the pike itself is unbreakable)
function kandy:virtue/diligence/weapon/mend_slot {slot:"armor.head",path:"head"}
function kandy:virtue/diligence/weapon/mend_slot {slot:"armor.chest",path:"chest"}
function kandy:virtue/diligence/weapon/mend_slot {slot:"armor.legs",path:"legs"}
function kandy:virtue/diligence/weapon/mend_slot {slot:"armor.feet",path:"feet"}
execute if score #mended tem_tmp matches 1.. at @s run playsound minecraft:block.anvil.use player @a[distance=..16] ~ ~ ~ 0.5 1.6
