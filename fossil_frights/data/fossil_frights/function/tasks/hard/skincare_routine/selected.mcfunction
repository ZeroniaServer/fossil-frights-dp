execute if score $skincare_routine_sel ff_task_state matches 0 run scoreboard players add $task_selected_total ff_task_state 1
execute if score $skincare_routine_sel ff_task_state matches 0 run function fossil_frights:tasks/task_book_shelf/insert_from_loot_table {loot_table:"fossil_frights:items/task_books/hard/skincare_routine"}
scoreboard players set $skincare_routine_sel ff_task_state 1
scoreboard players set $skincare_routine_done ff_task_state 0
function fossil_frights:tasks/tracker/refresh
