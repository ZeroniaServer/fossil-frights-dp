execute if score $feed_the_plants_sel ff_task_state matches 0 run scoreboard players add $task_selected_total ff_task_state 1
execute if score $feed_the_plants_sel ff_task_state matches 0 run loot insert 18 68 29 loot fossil_frights:items/task_books/medium/feed_the_plants
execute if score $feed_the_plants_sel ff_task_state matches 0 run function fossil_frights:tasks/task_book_shelf/update
scoreboard players set $feed_the_plants_sel ff_task_state 1
scoreboard players set $feed_the_plants_done ff_task_state 0
function fossil_frights:tasks/medium/feed_the_plants/spawn
function fossil_frights:tasks/tracker/refresh
