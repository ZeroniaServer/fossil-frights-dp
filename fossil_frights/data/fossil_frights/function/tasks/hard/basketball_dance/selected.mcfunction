execute if score $basketball_dance_sel ff_task_state matches 0 run scoreboard players add $task_selected_total ff_task_state 1
execute if score $basketball_dance_sel ff_task_state matches 0 run loot insert 18 68 29 loot fossil_frights:items/task_books/hard/basketball_dance
execute if score $basketball_dance_sel ff_task_state matches 0 run function fossil_frights:tasks/task_book_shelf/update
scoreboard players set $basketball_dance_sel ff_task_state 1
scoreboard players set $basketball_dance_done ff_task_state 0
scoreboard players set $basketball_dance_timer ff_task_state 0
scoreboard players set $basketball_dance_pose ff_task_state 0
scoreboard players set $basketball_dance_pose_tick ff_task_state 0
scoreboard players set $basketball_dance_head_tossed ff_task_state 0
scoreboard players set $basketball_dance_head_tossed_once ff_task_state 0
scoreboard players reset @a[predicate=fossil_frights:player/team/guard] ff_bb_shift_count
scoreboard players set @a[predicate=fossil_frights:player/team/guard] ff_bb_sneak_state 0
function fossil_frights:tasks/hard/basketball_dance/spawn_click
function fossil_frights:tasks/tracker/refresh
