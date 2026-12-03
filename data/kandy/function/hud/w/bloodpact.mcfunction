# The Blood Pact HP bar is gone; hide it for anyone who still has it up
# shortcut: one tag check per player per tick, delete this file (and its hud/player line) once old worlds have moved on
execute if entity @s[tag=kandy.hud.bloodhp] run function kandy:hud/hide {bar:"bloodhp"}
