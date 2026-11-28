execute unless predicate fossil_frights:game_state/heist_mode_active if score $day_active ff_day matches 1 if score $timer_started ff_day matches 1 if score $timer_frozen ff_day matches 0 if score #dinonog_bar ff_dinonog matches 1.. run scoreboard players operation #dinonog_bar ff_dinonog -= $party_member_count ff_game_state

execute if predicate fossil_frights:game_state/heist_mode_active run scoreboard players operation #dinonog_drain ff_dinonog = $heist_guard_count ff_heist
execute if predicate fossil_frights:game_state/heist_mode_active if score $timer_frozen ff_day matches 0 if score #dinonog_bar ff_dinonog matches 1.. run scoreboard players operation #dinonog_bar ff_dinonog -= #dinonog_drain ff_dinonog
execute if predicate fossil_frights:game_state/heist_mode_active if score #dinonog_bar ff_evilnog matches 1.. run scoreboard players remove #dinonog_bar ff_evilnog 1

execute if predicate fossil_frights:game_state/game_running if score #dinonog_display ff_dinonog < #dinonog_bar ff_dinonog run scoreboard players add #dinonog_display ff_dinonog 72
execute if predicate fossil_frights:game_state/game_running if score #dinonog_display ff_dinonog > #dinonog_bar ff_dinonog run scoreboard players remove #dinonog_display ff_dinonog 72
execute if predicate fossil_frights:game_state/game_running if score #dinonog_bar ff_dinonog matches 0 if score #dinonog_display ff_dinonog matches ..0 run scoreboard players set #dinonog_display ff_dinonog 0
execute if predicate fossil_frights:game_state/game_running if score #dinonog_bar ff_dinonog matches 3600 if score #dinonog_display ff_dinonog matches 3601.. run scoreboard players set #dinonog_display ff_dinonog 3600

function fossil_frights:frights/dinonog/update
