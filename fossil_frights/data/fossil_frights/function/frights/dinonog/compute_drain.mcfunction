# Drain Logic:
# Dinonog drains at a minimum of 2 per tick, out of 7200.
# Every guard adds 1 drain per tick, except the first
# In heists, if there are more thieves than guards, the difference between the guards and thieves is subtracted from the drain rate, with the minimum being 2 per tick
# If there are double the amount of thieves than there are guards, then passive drain is disabled entirely

# Meganog Cooldown Logic:
# Meganog's cooldown is the time it takes for a quarter of the full meter to drain
# Outside of heists, it is 60 seconds

execute if predicate fossil_frights:game_state/game_running unless predicate fossil_frights:game_state/heist_mode_active run scoreboard players operation #dinonog_drain ff_dinonog = $party_member_count ff_game_state
execute if predicate fossil_frights:game_state/heist_mode_active run scoreboard players operation #dinonog_drain ff_dinonog = $heist_guard_count ff_heist
scoreboard players add #dinonog_drain ff_dinonog 1

execute if predicate fossil_frights:game_state/heist_mode_active if score $heist_guard_count ff_heist < $heist_thief_count ff_heist run scoreboard players operation #heist_team_size_diff ff_heist = $heist_thief_count ff_heist
execute if predicate fossil_frights:game_state/heist_mode_active if score $heist_guard_count ff_heist < $heist_thief_count ff_heist run scoreboard players operation #heist_team_size_diff ff_heist -= $heist_guard_count ff_heist
execute if predicate fossil_frights:game_state/heist_mode_active if score $heist_guard_count ff_heist < $heist_thief_count ff_heist run scoreboard players operation #dinonog_drain ff_dinonog -= #heist_team_size_diff ff_heist

execute if score #dinonog_drain ff_dinonog matches ..1 run scoreboard players set #dinonog_drain ff_dinonog 2

execute if predicate fossil_frights:game_state/heist_mode_active if score $heist_guard_count ff_heist < $heist_thief_count ff_heist if score #heist_team_size_diff ff_heist >= $heist_guard_count ff_heist run scoreboard players set #dinonog_drain ff_dinonog 0

scoreboard players operation #meganog_cooldown_seconds ff_meganog = #dinonog_max ff_dinonog
execute if score #dinonog_drain ff_dinonog matches 1.. run scoreboard players operation #meganog_cooldown_seconds ff_meganog /= #dinonog_drain ff_dinonog
scoreboard players operation #meganog_cooldown_seconds ff_meganog /= #4 ff_constant

scoreboard players operation #meganog_cooldown_seconds ff_meganog /= #ticks_per_second ff_constant

execute unless predicate fossil_frights:game_state/heist_mode_active if score $party_member_count ff_game_state matches 1 run scoreboard players set #meganog_cooldown_seconds ff_meganog 60