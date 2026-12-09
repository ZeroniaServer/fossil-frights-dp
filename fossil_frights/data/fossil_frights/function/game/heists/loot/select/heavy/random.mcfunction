execute if score $heist_roll ff_heist matches 1 run function fossil_frights:game/heists/loot/select/heavy/treasure_chest
execute if score $heist_roll ff_heist matches 2 run function fossil_frights:game/heists/loot/select/heavy/warden
execute if score $heist_roll ff_heist matches 3 run function fossil_frights:game/heists/loot/select/heavy/crab
execute if score $heist_roll ff_heist matches 4 run function fossil_frights:game/heists/loot/select/heavy/raptor_skull
execute if score $heist_roll ff_heist matches 5 run function fossil_frights:game/heists/loot/select/heavy/biplane
execute if score $heist_roll ff_heist matches 6 run function fossil_frights:game/heists/loot/select/heavy/vault
execute if score $heist_roll ff_heist matches 7 run function fossil_frights:game/heists/loot/select/heavy/mammoth_tusk
execute if score $heist_roll ff_heist matches 8 run function fossil_frights:game/heists/loot/select/heavy/gold_shark
execute if score $heist_roll ff_heist matches 9 run function fossil_frights:game/heists/loot/select/heavy/giant_acorn

tellraw @a "heavy/random called"

execute if score $heist_duel_round ff_game_state matches 2 run return 0
execute if predicate fossil_frights:game_state/duel_mode_active store result storage fossil_frights:heist_loot index int 1 run scoreboard players get $heist_loot_index ff_heist_loot_memory
execute if predicate fossil_frights:game_state/duel_mode_active run function fossil_frights:game/heists/loot/select/duel/save_loot with storage fossil_frights:heist_loot