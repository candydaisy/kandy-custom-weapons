# Run as and at a player starting a right-click with the staff
execute if score @s kandy.cd.kindness matches 1.. run return run playsound minecraft:block.note_block.bass player @s ~ ~ ~ 0.6 0.6
function kandy:virtue/active {virtue:"kindness"}
