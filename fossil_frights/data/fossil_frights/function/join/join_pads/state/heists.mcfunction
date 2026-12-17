execute if score $settings_randomizer_on ff_game_state matches 1.. run function fossil_frights:join/join_pads/set_both {type:"random",color:"yellow"}
execute if score $settings_randomizer_on ff_game_state matches 1.. run return run scoreboard players set $join_pad_both ff_join_pads 4

execute if score $settings_randomizer_on ff_game_state matches ..0 run function fossil_frights:join/join_pads/set_left {type:"guards",color:"gold"}
execute if score $settings_randomizer_on ff_game_state matches ..0 run function fossil_frights:join/join_pads/set_right {type:"thieves",color:"red"}
execute if score $settings_randomizer_on ff_game_state matches ..0 run scoreboard players set $join_pad_left ff_join_pads 2
execute if score $settings_randomizer_on ff_game_state matches ..0 run scoreboard players set $join_pad_right ff_join_pads 2