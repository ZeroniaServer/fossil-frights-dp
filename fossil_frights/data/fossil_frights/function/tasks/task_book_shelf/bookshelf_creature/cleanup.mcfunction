scoreboard players reset #bookshelf_creature_active ff_global
scoreboard players reset #bookshelf_creature_start_timestamp ff_global
scoreboard players reset #bookshelf_creature_spoke ff_global

kill @e[type=minecraft:interaction,tag=ff_bookshelf_creature]
kill @e[type=minecraft:area_effect_cloud,tag=ff_bookshelf_creature]
kill @e[type=minecraft:item_display,tag=ff_bookshelf_creature]
execute as @e[type=minecraft:vindicator,tag=ff_bookshelf_creature] run function fossil_frights:entity/kill_discretely
execute as @e[type=minecraft:strider,tag=ff_bookshelf_creature] run function fossil_frights:entity/kill_discretely

function fossil_frights:display/task_book_shelf/show
