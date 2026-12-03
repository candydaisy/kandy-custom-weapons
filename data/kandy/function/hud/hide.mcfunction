# Hide one bar once, when it stops being shown, instead of every tick
$tag @s remove kandy.hud.$(bar)
$data modify storage kandy:hud bar set value "$(bar)"
function kandy:hud/hide_bar with storage kandy:hud
