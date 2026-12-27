execute if score $fire_pottery_sel ff_task_state matches 0 run scoreboard players add $task_selected_total ff_task_state 1
execute if score $fire_pottery_sel ff_task_state matches 0 run loot insert 18 68 29 loot fossil_frights:items/task_books/easy/fire_pottery
execute if score $fire_pottery_sel ff_task_state matches 0 run function fossil_frights:tasks/task_book_shelf/update
scoreboard players set $fire_pottery_sel ff_task_state 1
scoreboard players set $fire_pottery_done ff_task_state 0
function fossil_frights:tasks/easy/fire_pottery/reset
function fossil_frights:tasks/tracker/refresh
