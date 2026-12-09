execute if predicate fossil_frights:game_state/duel_mode_active if score $heist_duel_round ff_game_state matches 2 run return 0

execute store result score $heist_roll ff_heist run random value 1..5
scoreboard players operation $duel_first_loot ff_heist = $heist_roll ff_heist
function fossil_frights:game/heists/loot/select/duel/non_basement_pick
execute store result score $heist_roll ff_heist run random value 1..4
execute if score $heist_roll ff_heist >= $duel_first_loot ff_heist run scoreboard players add $heist_roll ff_heist 1
function fossil_frights:game/heists/loot/select/duel/non_basement_pick
