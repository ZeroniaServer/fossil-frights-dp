execute if score $return_the_key_sel ff_task_state matches 0 run scoreboard players add $task_selected_total ff_task_state 1
execute if score $return_the_key_sel ff_task_state matches 0 run function fossil_frights:tasks/task_book_shelf/insert_from_loot_table {loot_table:"fossil_frights:items/task_books/hard/return_the_key"}
scoreboard players set $return_the_key_sel ff_task_state 1
scoreboard players set $return_the_key_done ff_task_state 0
function fossil_frights:tasks/hard/return_the_key/setup_roots
function fossil_frights:tasks/hard/return_the_key/spawn
function fossil_frights:tasks/tracker/refresh
