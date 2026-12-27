execute if score $wash_muddy_sherd_sel ff_task_state matches 0 run scoreboard players add $task_selected_total ff_task_state 1
execute if score $wash_muddy_sherd_sel ff_task_state matches 0 run loot insert 18 68 29 loot fossil_frights:items/task_books/medium/wash_muddy_sherd
execute if score $wash_muddy_sherd_sel ff_task_state matches 0 run function fossil_frights:tasks/task_book_shelf/update
scoreboard players set $wash_muddy_sherd_sel ff_task_state 1
scoreboard players set $wash_muddy_sherd_done ff_task_state 0
function fossil_frights:tasks/tracker/refresh
function fossil_frights:tasks/medium/wash_muddy_sherd/spawn
