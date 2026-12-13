scoreboard players set $duel_lead_announced ff_game_state 1
execute unless score $duel_button_id ff_game_state matches 2.. run scoreboard players set $duel_button_id ff_game_state 1
execute if score $duel_button_id ff_game_state matches 2147483647 run scoreboard players set $duel_button_id ff_game_state 1
scoreboard players add $duel_button_id ff_game_state 1
execute store result storage fossil_frights:duel_button id int 1 run scoreboard players get $duel_button_id ff_game_state
function fossil_frights:game/heists/duel_lead/announce with storage fossil_frights:duel_button
