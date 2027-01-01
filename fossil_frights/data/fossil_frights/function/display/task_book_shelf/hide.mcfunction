execute unless score #task_book_shelf ff_display_visible matches 0 as @e[limit=1,type=minecraft:item_display,tag=ff_task_book_shelf_display,tag=!ff_bookshelf_creature] run data modify entity @s view_range set value 0
execute unless score #task_book_shelf ff_display_visible matches 0 run function fossil_frights:display/task_book_shelf/clear_collision
scoreboard players set #task_book_shelf ff_display_visible 0
