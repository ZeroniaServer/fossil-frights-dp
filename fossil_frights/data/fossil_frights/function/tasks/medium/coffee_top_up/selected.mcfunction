execute if score $coffee_top_up_sel ff_task_state matches 0 run scoreboard players add $task_selected_total ff_task_state 1
execute if score $coffee_top_up_sel ff_task_state matches 0 run function fossil_frights:tasks/task_book_shelf/insert_from_loot_table {loot_table:"fossil_frights:items/task_books/medium/coffee_top_up"}
scoreboard players set $coffee_top_up_sel ff_task_state 1
scoreboard players set $coffee_top_up_done ff_task_state 0
function fossil_frights:tasks/medium/coffee_top_up/spawn
function fossil_frights:tasks/tracker/refresh
