scoreboard players set $heist_post_game_any ff_heist 0

execute as @a[tag=ff_heist_stat_participant] run scoreboard players operation @s ff_heist_deaths_round = @s ff_deaths
execute as @a[tag=ff_heist_stat_participant] run scoreboard players operation @s ff_heist_deaths_round -= @s ff_heist_deaths_baseline

scoreboard players set $heist_loot_captured_round_max ff_heist_loot_captured_round 0
scoreboard players operation $heist_loot_captured_round_max ff_heist_loot_captured_round > @a[tag=ff_heist_stat_thief,scores={ff_heist_loot_captured_round=1..}] ff_heist_loot_captured_round
execute if score $heist_loot_captured_round_max ff_heist_loot_captured_round matches 1.. run scoreboard players set $heist_post_game_any ff_heist 1

scoreboard players set $heist_keys_stolen_round_max ff_heist_keys_stolen_round 0
scoreboard players operation $heist_keys_stolen_round_max ff_heist_keys_stolen_round > @a[tag=ff_heist_stat_thief,scores={ff_heist_keys_stolen_round=1..}] ff_heist_keys_stolen_round
execute if score $heist_keys_stolen_round_max ff_heist_keys_stolen_round matches 1.. run scoreboard players set $heist_post_game_any ff_heist 1

scoreboard players set $heist_deaths_round_max ff_heist_deaths_round 0
scoreboard players operation $heist_deaths_round_max ff_heist_deaths_round > @a[tag=ff_heist_stat_participant,scores={ff_heist_deaths_round=1..}] ff_heist_deaths_round
execute if score $heist_deaths_round_max ff_heist_deaths_round matches 1.. run scoreboard players set $heist_post_game_any ff_heist 1

scoreboard players set $heist_thieves_killed_round_max ff_heist_thieves_killed_round 0
scoreboard players operation $heist_thieves_killed_round_max ff_heist_thieves_killed_round > @a[tag=ff_heist_stat_guard,scores={ff_heist_thieves_killed_round=1..}] ff_heist_thieves_killed_round
execute if score $heist_thieves_killed_round_max ff_heist_thieves_killed_round matches 1.. run scoreboard players set $heist_post_game_any ff_heist 1

scoreboard players set $heist_dinonog_drank_round_max ff_heist_dinonog_drank_round 0
scoreboard players operation $heist_dinonog_drank_round_max ff_heist_dinonog_drank_round > @a[tag=ff_heist_stat_participant,scores={ff_heist_dinonog_drank_round=1..}] ff_heist_dinonog_drank_round
execute if score $heist_dinonog_drank_round_max ff_heist_dinonog_drank_round matches 1.. run scoreboard players set $heist_post_game_any ff_heist 1

execute unless predicate fossil_frights:game_state/duel_mode_active unless score $heist_post_game_any ff_heist matches 1.. run return 0

execute unless predicate fossil_frights:game_state/duel_mode_active run tellraw @a {"translate":"ff.heists.stats.title","color":"gold"}
execute if predicate fossil_frights:game_state/duel_mode_active run tellraw @a {"translate":"ff.duel.stats.title","fallback":"========== Round %s Stats ==========","color":"gold","with":[{"score":{"name":"$heist_duel_round","objective":"ff_game_state"}}]}
execute if predicate fossil_frights:game_state/duel_mode_active if score $heist_duel_round ff_game_state matches 2 run tellraw @a {translate:"ff.duel.round_result",fallback:"Round %s: %s collected $%s",color:"yellow",with:[{text:"1",color:"yellow"},{selector:"@a[predicate=fossil_frights:player/team/guard]",color:"yellow",separator:{translate:"ff.separator.and",color:"yellow"}},{score:{name:"$duel_round_one",objective:"ff_game_state"},color:"yellow"}]}
execute if predicate fossil_frights:game_state/duel_mode_active run tellraw @a {translate:"ff.duel.round_result",fallback:"Round %s: %s collected $%s",color:"yellow",with:[{score:{name:"$heist_duel_round",objective:"ff_game_state"},color:"yellow"},{selector:"@a[predicate=fossil_frights:player/team/thief]",color:"red",separator:{translate:"ff.separator.and",color:"yellow"}},{score:{name:"$heist_loot",objective:"ff_heist"},color:"yellow"}]}
execute if score $heist_loot_captured_round_max ff_heist_loot_captured_round matches 1.. run function fossil_frights:game/heists/end/post_game_stats/line_loot
execute if score $heist_keys_stolen_round_max ff_heist_keys_stolen_round matches 1.. run function fossil_frights:game/heists/end/post_game_stats/line_keys
execute if score $heist_deaths_round_max ff_heist_deaths_round matches 1.. run function fossil_frights:game/heists/end/post_game_stats/line_deaths
execute if score $heist_thieves_killed_round_max ff_heist_thieves_killed_round matches 1.. run function fossil_frights:game/heists/end/post_game_stats/line_kills
execute if score $heist_dinonog_drank_round_max ff_heist_dinonog_drank_round matches 1.. run function fossil_frights:game/heists/end/post_game_stats/line_dinonog
tellraw @a {"translate":"ff.heists.stats.separator","color":"gold"}
