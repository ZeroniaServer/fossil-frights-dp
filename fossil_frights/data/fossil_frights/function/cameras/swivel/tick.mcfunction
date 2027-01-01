execute unless predicate fossil_frights:game_state/game_mode/heists run return run function fossil_frights:cameras/swivel/reset
execute if predicate fossil_frights:game_state/game_mode/heists unless score $heist_round_active ff_game_state matches 1 run return run function fossil_frights:cameras/swivel/reset

execute as @e[type=minecraft:item_display,tag=ff_security_camera_11] at @s run function fossil_frights:cameras/swivel/top_floor
execute as @e[type=minecraft:item_display,tag=ff_security_camera_8] at @s run function fossil_frights:cameras/swivel/left_hall
execute as @e[type=minecraft:item_display,tag=ff_security_camera_9] at @s run function fossil_frights:cameras/swivel/aviary
