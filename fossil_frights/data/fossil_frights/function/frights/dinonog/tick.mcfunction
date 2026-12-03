execute unless predicate fossil_frights:game_state/heist_mode_active if score $day_active ff_day matches 1 if score $timer_started ff_day matches 1 if score $timer_frozen ff_day matches 0 if score #dinonog_bar ff_dinonog matches 1.. run scoreboard players operation #dinonog_bar ff_dinonog -= #dinonog_drain ff_dinonog

# execute if predicate fossil_frights:game_state/heist_mode_active run function fossil_frights:frights/dinonog/guard_pity
execute if predicate fossil_frights:game_state/heist_mode_active if score $timer_frozen ff_day matches 0 if score #dinonog_bar ff_dinonog matches 1.. run scoreboard players operation #dinonog_bar ff_dinonog -= #dinonog_drain ff_dinonog

execute if score #dinonog_bar ff_dinonog matches ..-1 run scoreboard players set #dinonog_bar ff_dinonog 0
execute if predicate fossil_frights:game_state/heist_mode_active if score #dinonog_bar ff_evilnog matches 1.. run scoreboard players remove #dinonog_bar ff_evilnog 1

execute if predicate fossil_frights:game_state/game_running if score #dinonog_display ff_dinonog < #dinonog_bar ff_dinonog run scoreboard players add #dinonog_display ff_dinonog 144
execute if predicate fossil_frights:game_state/game_running if score #dinonog_display ff_dinonog > #dinonog_bar ff_dinonog run scoreboard players remove #dinonog_display ff_dinonog 144
execute if predicate fossil_frights:game_state/game_running if score #dinonog_bar ff_dinonog matches 0 if score #dinonog_display ff_dinonog matches ..0 run scoreboard players set #dinonog_display ff_dinonog 0
execute if predicate fossil_frights:game_state/game_running if score #dinonog_bar ff_dinonog matches 7200 if score #dinonog_display ff_dinonog matches 7201.. run scoreboard players set #dinonog_display ff_dinonog 7200

function fossil_frights:frights/dinonog/update
