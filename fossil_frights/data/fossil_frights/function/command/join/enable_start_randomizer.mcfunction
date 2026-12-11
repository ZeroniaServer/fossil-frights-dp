execute if predicate fossil_frights:game_state/duel_mode_active run return 0
execute unless predicate fossil_frights:game_state/game_running run return 0
execute unless predicate fossil_frights:game_state/heist_mode_active run return 0
execute unless predicate fossil_frights:player/team/guard unless predicate fossil_frights:player/team/thief run return 0
tag @s add ff_settings_randomizer_on
execute if score $settings_randomizer_on ff_game_state matches 1 run return 1
scoreboard players set $settings_randomizer_on ff_game_state 1
function fossil_frights:join/join_pads/randomizer/setup
function fossil_frights:game/start_room/settings/board/refresh
