function fossil_frights:game/heists/loot/reset

execute if predicate fossil_frights:game_state/duel_mode_active if score $heist_duel_round ff_game_state matches 2 run execute store result storage fossil_frights:heist_loot index int 1 run scoreboard players get $heist_loot_index ff_heist_loot_memory
execute if predicate fossil_frights:game_state/duel_mode_active if score $heist_duel_round ff_game_state matches 2 run function fossil_frights:game/heists/loot/select/duel/load_loot with storage fossil_frights:heist_loot

function fossil_frights:game/heists/loot/select/common
execute unless predicate fossil_frights:game_state/duel_mode_active run function fossil_frights:game/heists/loot/select/uncommon
execute unless predicate fossil_frights:game_state/duel_mode_active run function fossil_frights:game/heists/loot/select/uncommon/non_basement
execute if predicate fossil_frights:game_state/duel_mode_active run function fossil_frights:game/heists/loot/select/duel/basement
execute if predicate fossil_frights:game_state/duel_mode_active run function fossil_frights:game/heists/loot/select/duel/non_basement
execute if predicate fossil_frights:game_state/duel_mode_active run function fossil_frights:game/heists/loot/select/duel/uncommon_values
function fossil_frights:game/heists/loot/select/rare
function fossil_frights:game/heists/loot/select/heavy
execute if predicate fossil_frights:game_state/duel_mode_active run function fossil_frights:game/heists/loot/select/duel/values
function fossil_frights:game/heists/loot/sync_all
function fossil_frights:game/heists/loot/reorder
function fossil_frights:key/lock/setup
function fossil_frights:game/heists/loot/render
