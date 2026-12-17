execute if score $settings_spectator_deny ff_game_state matches 1.. run function fossil_frights:join/join_pads/set_both {type:"queue",color:"yellow"}
execute if score $settings_spectator_deny ff_game_state matches 1.. run return run scoreboard players set $join_pad_both ff_join_pads 2

execute if score $settings_spectator_deny ff_game_state matches ..0 run function fossil_frights:join/join_pads/set_left {type:"queue",color:"yellow"}
execute if score $settings_spectator_deny ff_game_state matches ..0 run function fossil_frights:join/join_pads/set_right {type:"spectate",color:"gray"}
execute if score $settings_spectator_deny ff_game_state matches ..0 run scoreboard players set $join_pad_left ff_join_pads 1
execute if score $settings_spectator_deny ff_game_state matches ..0 run scoreboard players set $join_pad_right ff_join_pads 1