execute as @e[type=minecraft:item_display,tag=ff_infestation_bookcover] run function fossil_frights:tasks/hard/infestation/book_close
kill @e[type=minecraft:silverfish,tag=ff_infestation_silverfish]
kill @e[type=minecraft:interaction,tag=ff_infestation_click]
kill @e[type=minecraft:interaction,tag=ff_infestation_submit]
tag @a remove ff_infestation_office
tag @a remove ff_infestation_reader
scoreboard players set $infestation_submit ff_task_state 0
execute as @e[type=minecraft:text_display,tag=ff_infestation_count] run data modify entity @s text set value ""
scoreboard players reset @a ff_infestation_bite
