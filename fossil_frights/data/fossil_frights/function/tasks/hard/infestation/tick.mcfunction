execute if score $infestation_submit ff_task_state matches 1 run function fossil_frights:tasks/hard/infestation/resolve
execute if score $infestation_done ff_task_state matches 1 run return 0
execute if score $infestation_submit ff_task_state matches 2.. run scoreboard players remove $infestation_submit ff_task_state 1
execute positioned -31.375 82.125 79.375 unless entity @a[distance=..3,predicate=fossil_frights:player/is_playing,gamemode=!spectator,limit=1] if score $infestation_submit ff_task_state matches -1 run scoreboard players set $infestation_submit ff_task_state 0
execute positioned -31.375 82.125 79.375 if score $infestation_submit ff_task_state matches 0 if entity @a[distance=..3,predicate=fossil_frights:player/is_playing,gamemode=!spectator,limit=1] as @e[type=minecraft:item_display,tag=ff_infestation_bookcover,tag=!ff_infestation_book_open] run function fossil_frights:tasks/hard/infestation/book_open
execute positioned -31.375 82.125 79.375 unless entity @a[distance=..3,predicate=fossil_frights:player/is_playing,gamemode=!spectator,limit=1] if score $infestation_submit ff_task_state matches 0 if entity @e[type=minecraft:item_display,tag=ff_infestation_bookcover,tag=ff_infestation_book_open,limit=1] run function fossil_frights:tasks/hard/infestation/submit
scoreboard players add @a[predicate=fossil_frights:player/team/guard] ff_infestation_bite 0
scoreboard players remove @a[scores={ff_infestation_bite=1..}] ff_infestation_bite 1
execute as @a[predicate=fossil_frights:player/team/guard,gamemode=!spectator,scores={ff_infestation_bite=0}] at @s positioned ~ ~1 ~ if entity @e[type=minecraft:silverfish,tag=ff_infestation_fixed,distance=..1.5,limit=1] run function fossil_frights:tasks/hard/infestation/bite
