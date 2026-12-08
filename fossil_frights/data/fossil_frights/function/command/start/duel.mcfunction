execute if entity @s[tag=ff_fade_tp_active] run return 0
execute if entity @s[gamemode=spectator] if predicate fossil_frights:game_state/game_running run return run function fossil_frights:messages/error/cannot_spawn_while_active
execute if entity @s[gamemode=spectator] run function fossil_frights:join/spectator/command_exit
execute if entity @s[tag=ff_tutorial] run function fossil_frights:tutorial/stop_silent

scoreboard players set $duel_mode_active ff_game_state 1

execute if predicate fossil_frights:player/is_playing_parkour run function fossil_frights:lobby_games/parkour/end
execute if predicate fossil_frights:player/is_playing_temple_run run function fossil_frights:lobby_games/temple_run/end
execute if predicate fossil_frights:player/is_playing_ant_fight run function fossil_frights:lobby_games/ant_fight/end
execute unless predicate fossil_frights:game_state/game_running if score $active_set ff_game_state matches 0 unless entity @a[limit=1,tag=ff_in_queue] run function fossil_frights:join/guard/enter
execute if predicate fossil_frights:player/is_playing run return run function fossil_frights:game/start_room/settings/gamemode/heists/click

execute unless function fossil_frights:game/start_room/settings/gamemode/can_change run return 0
execute if predicate fossil_frights:game_state/duel_mode_active run return 0
function fossil_frights:game/start_room/settings/gamemode/duel/request

execute unless predicate fossil_frights:player/is_playing if predicate fossil_frights:game_state/game_running run function fossil_frights:join/queue/enter
