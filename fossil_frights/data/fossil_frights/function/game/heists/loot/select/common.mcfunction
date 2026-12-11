execute if predicate fossil_frights:game_state/duel_mode_active if score $heist_duel_round ff_game_state matches 2 run return 0

execute if score $heist_common_selected ff_heist matches 5.. run return 0
execute store result score $heist_roll ff_heist run random value 1..23
function fossil_frights:game/heists/loot/select/common/random
execute if score $heist_common_selected ff_heist matches ..4 run function fossil_frights:game/heists/loot/select/common
