# Public leave route.
function fossil_frights:player/clear_posteffects
tag @s remove ff_day_tutorial_prompt_open
tag @s remove ff_day_tutorial_prompt_button_latched
tag @s remove ff_tutorial_pending
scoreboard players set @s ff_tutorial_prompt 0
execute if entity @s[tag=ff_tutorial] run return run function fossil_frights:tutorial/stop_silent
execute if entity @s[tag=ff_camera_remote_active] run function fossil_frights:items/heists/camera_remote/exit
execute if entity @s[tag=ff_forced_spectate] run function fossil_frights:cameras/forced_spectate_exit
execute if predicate fossil_frights:game_state/heist_mode_active as @s if predicate fossil_frights:player/team/guard run scoreboard players remove $heist_guard_count ff_heist 1
execute if predicate fossil_frights:game_state/heist_mode_active as @s if predicate fossil_frights:player/team/thief run scoreboard players remove $heist_thief_count ff_heist 1
execute unless entity @s[tag=ff_game_end_cleanup] unless score $victory_complete ff_game_state matches 1 if predicate fossil_frights:player/is_playing run function fossil_frights:messages/leave/player_left
execute if predicate fossil_frights:player/is_playing run return run function fossil_frights:command/leave/active
execute if entity @s[gamemode=spectator] run return run function fossil_frights:command/leave/spectator
execute if predicate fossil_frights:player/is_playing_ant_fight run tag @s add ff_ant_fight_leave
execute if predicate fossil_frights:player/is_playing_ant_fight run return run function fossil_frights:lobby_games/ant_fight/end
execute if predicate fossil_frights:player/is_playing_parkour run tag @s add ff_parkour_leave
execute if predicate fossil_frights:player/is_playing_parkour run return run function fossil_frights:lobby_games/parkour/end
execute if predicate fossil_frights:player/is_playing_temple_run run tag @s add ff_temple_run_leave
execute if predicate fossil_frights:player/is_playing_temple_run run return run function fossil_frights:lobby_games/temple_run/end
execute if entity @s[tag=ff_sulfur_strikers] run return run function fossil_frights:lobby_games/stop_all
execute if entity @s[tag=ff_in_queue] run function fossil_frights:messages/queue/left
execute if entity @s[tag=ff_in_queue] run return run function fossil_frights:join/queue/remove_player
function fossil_frights:messages/error/cannot_leave_not_active
