execute unless predicate fossil_frights:game_state/game_running run return run function fossil_frights:join/join_pads/state/join

execute if predicate fossil_frights:game_state/game_running if predicate fossil_frights:game_state/game_mode/frights unless predicate fossil_frights:game_state/party_mode_active run return run function fossil_frights:join/join_pads/state/game_running
execute if predicate fossil_frights:game_state/game_running if predicate fossil_frights:game_state/game_mode/frights if score $day_current ff_day matches 1.. run return run function fossil_frights:join/join_pads/state/game_running
execute if predicate fossil_frights:game_state/game_running if predicate fossil_frights:game_state/game_mode/heists if score $heist_round_active ff_game_state matches 1.. run return run function fossil_frights:join/join_pads/state/game_running

execute if predicate fossil_frights:game_state/game_running if predicate fossil_frights:game_state/game_mode/frights if predicate fossil_frights:game_state/party_mode_active run return run function fossil_frights:join/join_pads/state/party
execute if predicate fossil_frights:game_state/game_running if predicate fossil_frights:game_state/game_mode/heists run return run function fossil_frights:join/join_pads/state/heists