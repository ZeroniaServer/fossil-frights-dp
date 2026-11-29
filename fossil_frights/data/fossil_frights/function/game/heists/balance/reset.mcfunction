scoreboard players add #reset_count ff_balance_reset 1
scoreboard players reset * ff_balance
scoreboard players operation @a ff_balance_reset = #reset_count ff_balance_reset
execute if predicate fossil_frights:game_state/heist_mode_active as @a run function fossil_frights:game/heists/balance/show
