execute if score $heist_round_active ff_game_state matches 1.. run return 0
execute if score $day_active ff_game_state matches 1.. run return 0

execute if predicate fossil_frights:game_state/duel_mode_active if score $heist_duel_round ff_game_state matches ..1 run return run bossbar set fossil_frights:bossbar name {font:"fossil_frights:small_caps",translate:"ff.bossbar.waiting_to_start_round_one"}
execute if predicate fossil_frights:game_state/duel_mode_active if score $heist_duel_round ff_game_state matches 2.. run return run bossbar set fossil_frights:bossbar name {font:"fossil_frights:small_caps",translate:"ff.bossbar.waiting_to_start_round_two"}
bossbar set fossil_frights:bossbar name {font:"fossil_frights:small_caps",translate:"ff.bossbar.waiting_to_start"}
