function fossil_frights:game/heists/loot/reset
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
