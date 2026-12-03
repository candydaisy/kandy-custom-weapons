# Reaper's Knuckle souls are gone (it is the Ascetic's Rosary now): hide the old bar once per player
execute if entity @s[tag=!kandy.hud.rpr_hid] run function kandy:hud/hide {bar:"rpr_soul"}
tag @s add kandy.hud.rpr_hid
