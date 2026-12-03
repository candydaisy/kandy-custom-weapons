# Embrace knockback fires once, on the player update after it was set
scoreboard players set @a[scores={lust_kb=1..}] lust_kb 0

function kandy:sin/lust/weapon/desire
function kandy:sin/lust/weapon/effect
function kandy:sin/lust/weapon/price
function kandy:sin/lust/weapon/visual

# Right-click: Embrace. lust_use is set by the using_item advancement; only the first tick of a press counts
execute as @a[tag=kandy.lust.w,scores={lust_use=1}] unless score @s lust_held matches 1 at @s run function kandy:sin/lust/weapon/press
scoreboard players add @a lust_use 0
execute as @a run scoreboard players operation @s lust_held = @s lust_use
scoreboard players set @a[scores={lust_use=1..}] lust_use 0
