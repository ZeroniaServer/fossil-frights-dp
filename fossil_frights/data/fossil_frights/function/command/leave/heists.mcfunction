effect clear @s minecraft:invisibility
function fossil_frights:game/heists/invisibility_fx/check_player
scoreboard players reset @s ff_heist_punch_cd
scoreboard players set @s ff_heist_punch_fx 0
scoreboard players reset @s ff_heist_invis_ticks
function fossil_frights:player/lobby_reset_active
stopsound @s record fossil_frights:heists.music
execute as @s if predicate fossil_frights:player/team/guard run scoreboard players remove $heist_guard_count ff_heist 1
execute as @s if predicate fossil_frights:player/team/thief run scoreboard players remove $heist_thief_count ff_heist 1
function fossil_frights:frights/dinonog/compute_drain
execute unless predicate fossil_frights:game_state/game_running unless entity @a[predicate=fossil_frights:player/team/guard,limit=1] unless entity @a[predicate=fossil_frights:player/team/thief,limit=1] unless score $victory_complete ff_game_state matches 1 run function fossil_frights:messages/leave/active_player_left
