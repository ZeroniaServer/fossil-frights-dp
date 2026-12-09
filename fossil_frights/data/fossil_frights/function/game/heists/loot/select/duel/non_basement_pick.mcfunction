execute if score $heist_roll ff_heist matches 1 run return run function fossil_frights:game/heists/loot/select/uncommon/credit_reel
execute if score $heist_roll ff_heist matches 2 run return run function fossil_frights:game/heists/loot/select/uncommon/icy_sherd
execute if score $heist_roll ff_heist matches 3 run return run function fossil_frights:game/heists/loot/select/uncommon/carrot_cake
execute if score $heist_roll ff_heist matches 4 run return run function fossil_frights:game/heists/loot/select/uncommon/coal
execute if score $heist_roll ff_heist matches 5 run return run function fossil_frights:game/heists/loot/select/uncommon/hot_chocolate

execute if predicate fossil_frights:game_state/duel_mode_active store result storage fossil_frights:heist_loot index int 1 run scoreboard players get $heist_loot_index ff_heist_loot_memory
execute if predicate fossil_frights:game_state/duel_mode_active run function fossil_frights:game/heists/loot/select/duel/save_loot with storage fossil_frights:heist_loot