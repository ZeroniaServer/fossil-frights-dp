execute if predicate {type:"minecraft:random_chance",chance:0.05} run function fossil_frights:tasks/final/final_task/screen/interference/spawn

execute unless entity @a[limit=1,gamemode=!spectator,predicate=fossil_frights:player/team/guard,predicate=fossil_frights:location/room/floor_3/the_lab] run return run schedule function fossil_frights:tasks/final/final_task/screen/waiting 1t

function fossil_frights:tasks/final/final_task/screen/set_final
particle minecraft:firework -19.5 108.1 63.9 0.7 0 0 0.05 3
