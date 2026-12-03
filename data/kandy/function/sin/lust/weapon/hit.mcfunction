# Advancement reward: the wielder landed a charged hit, the pact pays out next tick
advancement revoke @s only kandy:sin/lust/hit
scoreboard players set @s blood_hit 1
# A sprint-hit clears the sprint flag and slows you: keep the run alive for 0.5s
scoreboard players set @s lust_grace 10
