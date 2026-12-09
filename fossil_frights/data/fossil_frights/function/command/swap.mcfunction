execute unless predicate fossil_frights:game_state/game_running run return run function fossil_frights:messages/error/no_game_running
execute unless score $heist_round_active ff_game_state matches 0 run return run function fossil_frights:messages/error/game_in_progress
execute unless predicate fossil_frights:game_state/duel_mode_active run return run function fossil_frights:messages/error/no_duel_running
execute unless score $heist_duel_round ff_game_state matches 1 run return run function fossil_frights:messages/error/only_after_round_1

function fossil_frights:game/heists/swap