execute if score $restock_plushies_sel ff_task_state matches 0 run scoreboard players add $task_selected_total ff_task_state 1
execute if score $restock_plushies_sel ff_task_state matches 0 run loot insert 18 68 29 loot fossil_frights:items/task_books/medium/restock_plushies
execute if score $restock_plushies_sel ff_task_state matches 0 run function fossil_frights:tasks/task_book_shelf/update
scoreboard players set $restock_plushies_sel ff_task_state 1
scoreboard players set $restock_plushies_done ff_task_state 0
function fossil_frights:tasks/medium/restock_plushies/spawn
function fossil_frights:tasks/tracker/refresh
