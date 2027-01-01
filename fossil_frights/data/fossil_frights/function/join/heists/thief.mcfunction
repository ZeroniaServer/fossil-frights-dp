execute if score $victory_complete ff_game_state matches 1 run return run function fossil_frights:messages/error/game_in_progress
execute unless predicate fossil_frights:game_state/game_mode/heists run return run function fossil_frights:messages/error/heists_mode_required_to_join_team
execute unless predicate fossil_frights:game_state/game_running run return run function fossil_frights:messages/error/heists_mode_required_to_join_team
execute if score $heist_round_active ff_game_state matches 1.. run return run function fossil_frights:messages/error/game_in_progress
execute if entity @s[gamemode=spectator] run return run function fossil_frights:messages/error/cannot_join_heist_team_while_spectating
execute if entity @s[tag=ff_fade_tp_active] unless entity @s[tag=ff_quick_start_heists_assigning] unless entity @s[tag=ff_join_start_heists] run return 0
execute if score @s ff_join_cooldown matches 1.. run return 0
execute if entity @s[predicate=fossil_frights:player/team/thief] run return run function fossil_frights:messages/error/already_on_team
function fossil_frights:join/thief
