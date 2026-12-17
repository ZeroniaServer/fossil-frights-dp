kill @e[tag=ff_join_pad_left]
kill @e[tag=ff_join_pad_right]
kill @e[tag=ff_join_pad_both]
scoreboard players set $join_pad_left ff_game_state 0
scoreboard players set $join_pad_right ff_game_state 0
scoreboard players set $join_pad_both ff_game_state 0

function fossil_frights:join/join_pads/state/join