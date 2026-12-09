execute if score $heist_roll ff_heist matches 1 run function fossil_frights:game/heists/loot/select/uncommon/credit_reel
execute if score $heist_roll ff_heist matches 2 run function fossil_frights:game/heists/loot/select/uncommon/icy_sherd
execute if score $heist_roll ff_heist matches 3 run function fossil_frights:game/heists/loot/select/uncommon/carrot_cake
execute if score $heist_roll ff_heist matches 4 run function fossil_frights:game/heists/loot/select/uncommon/coal
execute if score $heist_roll ff_heist matches 5 run function fossil_frights:game/heists/loot/select/uncommon/hot_chocolate

tellraw @a "duel/non_basement_pick called"

execute if score $heist_duel_round ff_game_state matches 2 run return 0
execute if predicate fossil_frights:game_state/duel_mode_active store result storage fossil_frights:heist_loot index int 1 run scoreboard players get $heist_loot_index ff_heist_loot_memory
execute if predicate fossil_frights:game_state/duel_mode_active run function fossil_frights:game/heists/loot/select/duel/save_loot with storage fossil_frights:heist_loot