execute if predicate fossil_frights:player/team/guard run return run function fossil_frights:messages/error/already_on_team
execute if predicate fossil_frights:player/team/thief run return run function fossil_frights:messages/error/already_on_team
execute unless predicate fossil_frights:game_state/game_running run return run function fossil_frights:command/join/random_start
function fossil_frights:join/heists/random
