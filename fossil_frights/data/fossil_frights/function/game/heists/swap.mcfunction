execute unless predicate fossil_frights:game_state/duel_mode_active run return 0

stopsound @a record fossil_frights:heists.music
scoreboard players set $heist_duel_swap ff_game_state 1

scoreboard players set @a ff_heist_team_memory 0
execute as @a[predicate=fossil_frights:player/team/guard] run scoreboard players set @s ff_heist_team_memory 1
execute as @a[predicate=fossil_frights:player/team/thief] run scoreboard players set @s ff_heist_team_memory 2

function fossil_frights:game/reset

scoreboard players set $game_running ff_game_state 1
scoreboard players set $heist_round_active ff_game_state 1
scoreboard players set $duel_mode_active ff_game_state 1
scoreboard players set $heist_duel_round ff_game_state 2

function fossil_frights:messages/bossbar/waiting_to_start
function fossil_frights:game/heists/activate
execute as @a if score @s ff_heist_team_memory matches 1 run function fossil_frights:join/thief
execute as @a if score @s ff_heist_team_memory matches 2 run function fossil_frights:join/guard/heist_enter

scoreboard players set $heist_duel_swap ff_game_state 0