# Every virtue weapon's active ability goes through here: function kandy:virtue/active {virtue:"humility"}
# Each virtue weapon has its own cooldown (kandy.cd.<virtue>); the active sets it
# Sealed by a Collapsing Singularity: no actives
execute if entity @s[tag=kandy.sealed] run return fail
$execute if score @s kandy.cd.$(virtue) matches 1.. run return fail
$return run function kandy:virtue/$(virtue)/weapon/active
