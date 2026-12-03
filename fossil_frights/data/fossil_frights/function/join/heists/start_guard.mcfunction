execute if score $active_set ff_game_state matches 0 run function fossil_frights:join/guard/enter
execute unless predicate fossil_frights:player/team/guard run function fossil_frights:join/guard/enter
execute unless predicate fossil_frights:player/team/guard run return 0
execute unless predicate fossil_frights:game_state/game_running run function fossil_frights:game/start
function fossil_frights:game/heists/activate
function fossil_frights:messages/heists/joined_guards
