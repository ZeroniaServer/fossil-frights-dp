function fossil_frights:locator_bar/markers/sync_tasks
function fossil_frights:locator_bar/markers/sync_hazards
execute if predicate fossil_frights:game_state/game_mode/heists if score $heist_round_active ff_game_state matches 1 run function fossil_frights:locator_bar/markers/sync_loot
execute if predicate fossil_frights:game_state/game_mode/frights run kill @e[type=minecraft:armor_stand,tag=ff_loot_compass_target]
