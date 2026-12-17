tag @e[type=minecraft:mannequin,tag=ff_queue_mannequin] remove ff_queue_owner_online
execute as @a[tag=ff_in_queue] run function fossil_frights:join/queue/mark_owner_online
execute unless predicate fossil_frights:game_state/game_running if entity @e[type=minecraft:marker,tag=ff_rejoin_marker] run function fossil_frights:game/rejoin/cleanup/all
execute unless predicate fossil_frights:game_state/game_running run return 0
execute if predicate fossil_frights:game_state/party_mode_active if entity @e[type=minecraft:marker,tag=ff_rejoin_marker] run function fossil_frights:game/rejoin/cleanup/all
execute if predicate fossil_frights:game_state/party_mode_active run return 0
execute if predicate fossil_frights:game_state/game_mode/heists unless score $heist_round_active ff_game_state matches 1 if entity @e[type=minecraft:marker,tag=ff_rejoin_marker] run function fossil_frights:game/rejoin/cleanup/all
execute if predicate fossil_frights:game_state/game_mode/heists unless score $heist_round_active ff_game_state matches 1 run return 0
tag @e[type=minecraft:marker,tag=ff_rejoin_marker] remove ff_rejoin_online
execute if predicate fossil_frights:game_state/game_mode/frights as @a[predicate=fossil_frights:player/team/guard,scores={ff_leave_game_seen=-2147483648..2147483647}] at @s run function fossil_frights:game/rejoin/state/register_frights
execute if predicate fossil_frights:game_state/game_mode/heists if score $heist_round_active ff_game_state matches 1 as @a[predicate=fossil_frights:player/team/guard,tag=ff_heist_stat_participant,scores={ff_leave_game_seen=-2147483648..2147483647}] at @s run function fossil_frights:game/rejoin/state/register
execute if predicate fossil_frights:game_state/game_mode/heists if score $heist_round_active ff_game_state matches 1 as @a[predicate=fossil_frights:player/team/thief,tag=ff_heist_stat_participant,scores={ff_leave_game_seen=-2147483648..2147483647}] at @s run function fossil_frights:game/rejoin/state/register
execute as @e[type=minecraft:marker,tag=ff_rejoin_marker,tag=!ff_rejoin_online,tag=!ff_rejoin_ghosted] at @s run function fossil_frights:game/rejoin/ghost/disconnect
execute as @e[type=minecraft:mannequin,tag=ff_queue_mannequin,tag=!ff_queue_owner_online] run function fossil_frights:join/queue/remove_stand
execute if predicate fossil_frights:game_state/game_mode/heists if score $heist_round_active ff_game_state matches 1 unless entity @a[predicate=fossil_frights:player/team/guard] unless entity @a[limit=1,predicate=fossil_frights:player/team/thief] unless entity @e[type=minecraft:marker,tag=ff_rejoin_marker,tag=!ff_rejoin_ghosted] run function fossil_frights:game/reset

execute if score $run_multiplayer ff_game_state matches 1 unless predicate fossil_frights:game_state/party_mode_active if predicate fossil_frights:game_state/game_mode/frights unless entity @a[limit=1,predicate=fossil_frights:player/team/guard] if entity @e[type=minecraft:marker,tag=ff_rejoin_marker,tag=ff_rejoin_frights] run function fossil_frights:game/reset

scoreboard players remove @e[type=minecraft:marker,tag=ff_rejoin_marker,tag=ff_rejoin_ghosted] ff_rejoin_ticks 1
execute as @e[type=minecraft:marker,tag=ff_rejoin_marker,tag=ff_rejoin_ghosted] at @s run function fossil_frights:game/rejoin/ghost/countdown
execute as @e[type=minecraft:marker,tag=ff_rejoin_marker,tag=ff_rejoin_ghosted,scores={ff_rejoin_ticks=..0}] at @s run function fossil_frights:game/rejoin/ghost/expire
