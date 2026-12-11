execute unless predicate fossil_frights:game_state/duel_mode_active if score $victory_complete ff_game_state matches 1 run function fossil_frights:messages/error/game_in_progress
execute unless predicate fossil_frights:game_state/duel_mode_active if score $victory_complete ff_game_state matches 1 run return 0
execute if predicate fossil_frights:game_state/duel_mode_active unless score $heist_duel_round ff_game_state matches 1 if score $victory_complete ff_game_state matches 1 run return run function fossil_frights:messages/error/game_in_progress
tag @s add ff_join_random
execute unless predicate fossil_frights:game_state/game_running if score @s ff_balance matches ..-1 run return run function fossil_frights:join/heists/start_guard
execute unless predicate fossil_frights:game_state/game_running if score @s ff_balance matches 1.. run return run function fossil_frights:join/heists/start_thief
execute unless predicate fossil_frights:game_state/game_running store result score #roll ff_join_balance run random value 0..1
execute unless predicate fossil_frights:game_state/game_running if score #roll ff_join_balance matches 0 run return run function fossil_frights:join/heists/start_guard
execute unless predicate fossil_frights:game_state/game_running run return run function fossil_frights:join/heists/start_thief
execute unless predicate fossil_frights:game_state/heist_mode_active run return run function fossil_frights:command/start
execute if score $heist_round_active ff_game_state matches 1.. run return run function fossil_frights:join/queue/enter
execute if entity @s[gamemode=spectator] run function fossil_frights:messages/error/cannot_join_heist_team_while_spectating
execute if entity @s[gamemode=spectator] run return 0
execute if score @s ff_join_cooldown matches 1.. run return 0
execute if entity @s[tag=ff_admin_random_target] run function fossil_frights:player/set_team/lobby
execute if entity @s[tag=ff_admin_random_target] run tag @s remove ff_fade_tp_active
execute if entity @s[tag=ff_admin_random_target] run scoreboard players set @s ff_tp_action 0
execute if entity @s[tag=ff_admin_random_target] run scoreboard players set @s ff_tp_delay 0
scoreboard players set #guards ff_join_balance 0
scoreboard players set #thieves ff_join_balance 0
execute as @a[predicate=fossil_frights:player/team/guard] run scoreboard players add #guards ff_join_balance 1
execute as @a[predicate=fossil_frights:player/team/thief] run scoreboard players add #thieves ff_join_balance 1
# Duel team selection
execute if predicate fossil_frights:game_state/duel_mode_active if score #guards ff_join_balance matches ..1 if score #guards ff_join_balance <= #thieves ff_join_balance run return run function fossil_frights:join/heists/guard
execute if predicate fossil_frights:game_state/duel_mode_active if score #thieves ff_join_balance matches ..1 run return run function fossil_frights:join/heists/thief
execute if predicate fossil_frights:game_state/duel_mode_active run return run function fossil_frights:messages/error/duel_team_full
# Heist team selection
execute if score #guards ff_join_balance < #thieves ff_join_balance if score @s ff_balance matches 2.. unless entity @s[tag=ff_fade_tp_active] unless entity @s[predicate=fossil_frights:player/team/thief] if entity @a[predicate=fossil_frights:player/team/thief,scores={ff_balance=..-2},gamemode=!spectator,limit=1] run return run function fossil_frights:join/heists/random_swap_thief
execute if score #guards ff_join_balance < #thieves ff_join_balance run return run function fossil_frights:join/guard/heist_enter
execute if score #thieves ff_join_balance < #guards ff_join_balance if score @s ff_balance matches ..-2 unless entity @s[tag=ff_fade_tp_active] unless entity @s[predicate=fossil_frights:player/team/guard] if entity @a[predicate=fossil_frights:player/team/guard,scores={ff_balance=2..},gamemode=!spectator,limit=1] run return run function fossil_frights:join/heists/random_swap
execute if score #thieves ff_join_balance < #guards ff_join_balance run return run function fossil_frights:join/thief
execute if score @s ff_balance matches ..-1 run return run function fossil_frights:join/guard/heist_enter
execute if score @s ff_balance matches 1.. run return run function fossil_frights:join/thief
execute store result score #roll ff_join_balance run random value 0..1
execute if score #roll ff_join_balance matches 0 run return run function fossil_frights:join/guard/heist_enter
function fossil_frights:join/thief
