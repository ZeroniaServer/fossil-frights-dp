setblock 18 71 29 minecraft:air strict
particle minecraft:block{block_state:"minecraft:chiseled_bookshelf"} 18.5 71.5 29.2 0.4 0.4 0.4 1 20

kill @e[type=minecraft:interaction,tag=ff_task_book_shelf_slot]
kill @e[type=minecraft:item_display,tag=ff_day_1_book_marker]
kill @e[type=minecraft:text_display,tag=ff_day_1_book_marker]
