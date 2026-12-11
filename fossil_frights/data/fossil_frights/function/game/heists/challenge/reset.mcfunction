execute unless predicate fossil_frights:game_state/duel_mode_active run scoreboard players set #heist_goal ff_heist 1000
execute if predicate fossil_frights:game_state/duel_mode_active run scoreboard players set #heist_goal ff_heist 0
scoreboard players set $heist_challenge_all ff_heist 0
execute if predicate fossil_frights:game_state/duel_mode_active run scoreboard players set $heist_challenge_all ff_heist 1
scoreboard players set $heist_challenge_total ff_heist 0
