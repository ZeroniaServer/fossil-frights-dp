scoreboard players set @s ff_heist_punch_fx 20
execute if score @s ff_heist_invisipunches matches 1 run scoreboard players set @s ff_heist_punch_fx 12
execute if score @s ff_heist_invisipunches matches 2 run scoreboard players set @s ff_heist_punch_fx 8
execute if score @s ff_heist_invisipunches matches 3.. run scoreboard players set @s ff_heist_punch_fx 4

execute if block ~ ~ ~ minecraft:powder_snow positioned ~ ~1 ~ run return run function fossil_frights:game/heists/punch/cooldown_particle_emit
execute if block ~ ~ ~ minecraft:crimson_pressure_plate positioned ~ ~0.25 ~ run return run function fossil_frights:game/heists/punch/cooldown_particle_emit
execute if block ~ ~ ~ minecraft:warped_pressure_plate positioned ~ ~0.375 ~ run return run function fossil_frights:game/heists/punch/cooldown_particle_emit
execute if block ~ ~ ~ minecraft:snow positioned ~ ~0.125 ~ run return run function fossil_frights:game/heists/punch/cooldown_particle_emit
execute if block ~ ~-0.125 ~ minecraft:snow positioned ~ ~0.125 ~ run return run function fossil_frights:game/heists/punch/cooldown_particle_emit
function fossil_frights:game/heists/punch/cooldown_particle_emit
