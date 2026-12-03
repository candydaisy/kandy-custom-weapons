# Run by kandy:chain_momentum right after its impulse, as the flung player: turn the view back (rotate only changes the look, not the momentum)
execute store result storage kandy:chainwarden rot.y float 0.01 run scoreboard players get @s cw_yaw
execute store result storage kandy:chainwarden rot.p float 0.01 run scoreboard players get @s cw_pitch
function kandy:sin/greed/weapon/fling_look with storage kandy:chainwarden rot
