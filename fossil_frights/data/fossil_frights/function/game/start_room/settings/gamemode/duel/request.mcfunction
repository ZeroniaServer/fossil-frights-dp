execute unless function fossil_frights:game/start_room/settings/gamemode/can_change_mode run return 0
function fossil_frights:game/start_room/settings/gamemode/count_players
execute if score $settings_active_guards ff_game_state matches 3.. run return run function fossil_frights:game/start_room/settings/gamemode/duel/remove_dialog
execute if score $settings_active_thieves ff_game_state matches 3.. run return run function fossil_frights:game/start_room/settings/gamemode/duel/remove_dialog
function fossil_frights:game/start_room/settings/gamemode/duel/apply
