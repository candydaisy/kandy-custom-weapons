# virtue/holders runs from kandy:tick before sin/tick, so the sins can see atonement
scoreboard players add @a kandy.cd.humility 0
scoreboard players add @a kandy.ccd.humility 0
scoreboard players add @a kandy.cd.charity 0
scoreboard players add @a kandy.ccd.charity 0
scoreboard players add @a kandy.cd.chastity 0
scoreboard players add @a kandy.ccd.chastity 0
scoreboard players add @a kandy.cd.kindness 0
scoreboard players add @a kandy.ccd.kindness 0
scoreboard players add @a kandy.cd.temperance 0
scoreboard players add @a kandy.ccd.temperance 0
scoreboard players add @a kandy.cd.patience 0
scoreboard players add @a kandy.ccd.patience 0
scoreboard players add @a kandy.cd.diligence 0
scoreboard players add @a kandy.ccd.diligence 0

scoreboard players remove @a[scores={kandy.vgift=1..}] kandy.vgift 1

function kandy:virtue/humility/weapon/tick
function kandy:virtue/humility/charm/tick
function kandy:virtue/charity/weapon/tick
function kandy:virtue/charity/charm/tick
function kandy:virtue/chastity/weapon/tick
function kandy:virtue/chastity/charm/tick
function kandy:virtue/kindness/weapon/tick
function kandy:virtue/kindness/charm/tick
function kandy:virtue/temperance/charm/tick
function kandy:virtue/patience/charm/tick
function kandy:virtue/diligence/weapon/tick
function kandy:virtue/diligence/charm/tick

scoreboard players remove @a[scores={kandy.cd.humility=1..}] kandy.cd.humility 1
scoreboard players remove @a[scores={kandy.ccd.humility=1..}] kandy.ccd.humility 1
scoreboard players remove @a[scores={kandy.cd.charity=1..}] kandy.cd.charity 1
scoreboard players remove @a[scores={kandy.ccd.charity=1..}] kandy.ccd.charity 1
scoreboard players remove @a[scores={kandy.cd.chastity=1..}] kandy.cd.chastity 1
scoreboard players remove @a[scores={kandy.ccd.chastity=1..}] kandy.ccd.chastity 1
scoreboard players remove @a[scores={kandy.cd.kindness=1..}] kandy.cd.kindness 1
scoreboard players remove @a[scores={kandy.ccd.kindness=1..}] kandy.ccd.kindness 1
scoreboard players remove @a[scores={kandy.cd.temperance=1..}] kandy.cd.temperance 1
scoreboard players remove @a[scores={kandy.ccd.temperance=1..}] kandy.ccd.temperance 1
scoreboard players remove @a[scores={kandy.cd.patience=1..}] kandy.cd.patience 1
scoreboard players remove @a[scores={kandy.ccd.patience=1..}] kandy.ccd.patience 1
scoreboard players remove @a[scores={kandy.cd.diligence=1..}] kandy.cd.diligence 1
scoreboard players remove @a[scores={kandy.ccd.diligence=1..}] kandy.ccd.diligence 1
