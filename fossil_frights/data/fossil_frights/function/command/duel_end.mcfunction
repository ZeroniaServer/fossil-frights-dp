execute unless score @s duel = $duel_button_id ff_game_state run return 0
execute unless predicate fossil_frights:player/is_playing run return 0
execute unless predicate fossil_frights:game_state/duel_mode_active run return 0
execute unless score $heist_duel_round ff_game_state matches 2 run return 0
execute unless score $heist_round_active ff_game_state matches 1 run return 0
execute unless score $duel_lead_announced ff_game_state matches 1 run return 0
execute unless score $heist_loot ff_heist > $duel_round_one ff_game_state run return 0
scoreboard players set $heist_timer ff_heist 0
function fossil_frights:game/heists/end/guards_win
