advancement revoke @s only fossil_frights:start_room/settings/spectators_click
execute unless function fossil_frights:game/start_room/settings/gamemode/can_change run return 0
execute if score $settings_spectator_deny ff_game_state matches 1 run tag @s add ff_settings_toggle_was_disabled
execute if entity @s[tag=ff_settings_toggle_was_disabled] run scoreboard players set $settings_spectator_deny ff_game_state 0
execute unless entity @s[tag=ff_settings_toggle_was_disabled] run scoreboard players set $settings_spectator_deny ff_game_state 1
execute if score $settings_spectator_deny ff_game_state matches 1 run tag @s add ff_settings_spectator_deny
execute unless score $settings_spectator_deny ff_game_state matches 1 run tag @s remove ff_settings_spectator_deny
tag @s remove ff_settings_toggle_was_disabled
execute if score $settings_spectator_deny ff_game_state matches 1 as @a[predicate=fossil_frights:player/team/spectator] run function fossil_frights:join/spectator/disabled_exit
function fossil_frights:game/start_room/settings/apply_preferences
function fossil_frights:join/join_pads/update
playsound minecraft:block.lever.click master @s ~ ~ ~ 1 1
