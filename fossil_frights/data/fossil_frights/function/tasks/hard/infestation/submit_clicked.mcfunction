advancement revoke @s only fossil_frights:tasks/hard/infestation/submit
execute unless predicate fossil_frights:game_state/game_running run return 0
execute unless score $day_active ff_day matches 1 run return 0
execute unless score $infestation_sel ff_task_state matches 1 run return 0
execute unless score $infestation_done ff_task_state matches 0 run return 0
execute unless score $infestation_submit ff_task_state matches 0 run return 0
execute unless entity @s[predicate=fossil_frights:player/team/guard,gamemode=!spectator] run return 0
execute unless entity @e[type=minecraft:item_display,tag=ff_infestation_bookcover,tag=ff_infestation_book_open,limit=1] run return 0
tag @a remove ff_infestation_reader
tag @s add ff_infestation_reader
function fossil_frights:tasks/hard/infestation/submit
