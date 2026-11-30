function kandy:holders
# Every player gets a stable id (ecl_pid) so a vortex, tether or mark remembers who made it
execute as @a unless score @s ecl_pid matches 1.. run function kandy:util/assign_pid
function kandy:team/tick



function kandy:virtue/holders
function kandy:sin/tick
function kandy:virtue/tick

function kandy:tempest/tick
function kandy:lifebloom/tick

function kandy:zephyr/tick
function kandy:abyssal_pearl/tick
function kandy:molten_core/tick
function kandy:void_talisman/tick
function kandy:stormcaller_coil/tick
function kandy:deepdelver_lamp/tick
function kandy:reapers_knuckle/tick
function kandy:wayfarers_compass/tick
function kandy:tinkers_whetstone/tick
function kandy:enderbrace/tick
function kandy:anglers_lure/tick
function kandy:harvesters_sheaf/tick
function kandy:slayers_tally/tick
function kandy:beastmasters_whistle/tick
function kandy:wardlight_lantern/tick

function kandy:hud/tick
