# Logic:
# By default, dinonog drains at a rate of 2 per tick and the maximum value is 7200
# The maximum 
# In heists and party mode, dinonog drains at a rate of 1 per tick per player on ff_guard
# In heists, if there are more thieves than guards, the difference between the guards and thieves is subtracted from the drain rate, with the minimum being 2 per tick

scoreboard players set #dinonog_drain ff_dinonog 2

execute if predicate fossil_frights:game_state/game_running unless predicate fossil_frights:game_state/heist_mode_active if score $heist_guard_count ff_heist matches 2.. run scoreboard players operation #dinonog_drain ff_dinonog += $party_member_count ff_game_state
execute if predicate fossil_frights:game_state/heist_mode_active if score $heist_guard_count ff_heist matches 2.. run scoreboard players operation #dinonog_drain ff_dinonog += $heist_guard_count ff_heist

# Remove the first guard's contribution to the base drain rate
execute if score #dinonog_drain ff_dinonog matches 3.. run scoreboard players remove #dinonog_drain ff_dinonog 1

execute if predicate fossil_frights:game_state/heist_mode_active if score $heist_guard_count ff_heist < $heist_thief_count ff_heist run scoreboard players operation #heist_team_size_diff ff_heist = $heist_thief_count ff_heist
execute if predicate fossil_frights:game_state/heist_mode_active if score $heist_guard_count ff_heist < $heist_thief_count ff_heist run scoreboard players operation #heist_team_size_diff ff_heist -= $heist_guard_count ff_heist
execute if predicate fossil_frights:game_state/heist_mode_active if score $heist_guard_count ff_heist < $heist_thief_count ff_heist run scoreboard players operation #dinonog_drain ff_dinonog -= #heist_team_size_diff ff_heist

execute if score #dinonog_drain ff_dinonog matches ..1 run scoreboard players set #dinonog_drain ff_dinonog 2