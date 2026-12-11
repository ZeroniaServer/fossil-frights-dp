execute if predicate fossil_frights:game_state/duel_mode_active if score $heist_duel_round ff_game_state matches 2 run return 0

execute if score $heist_heavy_selected ff_heist matches 1.. run return 0
execute unless predicate fossil_frights:game_state/duel_mode_active store result score $heist_roll ff_heist run random value 1..9
execute if predicate fossil_frights:game_state/duel_mode_active store result score $heist_roll ff_heist run random value 3..9
function fossil_frights:game/heists/loot/select/heavy/random
execute if score $heist_heavy_selected ff_heist matches 0 run function fossil_frights:game/heists/loot/select/heavy
