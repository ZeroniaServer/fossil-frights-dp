execute unless entity @e[limit=1,type=minecraft:sulfur_cube,tag=ff_ice_sculpture_driver] unless entity @e[limit=1,type=minecraft:sulfur_cube,tag=ff_heist_ice_sculpture_driver] run return 0

execute as @e[type=minecraft:sulfur_cube,tag=ff_ice_sculpture_driver] at @s run function fossil_frights:tasks/hard/ice_sculpture/ice_sculpture_driver_tick
execute as @e[type=minecraft:sulfur_cube,tag=ff_heist_ice_sculpture_driver] at @s run function fossil_frights:tasks/hard/ice_sculpture/ice_sculpture_driver_tick

schedule function fossil_frights:tasks/hard/ice_sculpture/ice_sculpture_driver_tick_schedule 1t
