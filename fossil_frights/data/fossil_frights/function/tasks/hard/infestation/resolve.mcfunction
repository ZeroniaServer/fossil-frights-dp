scoreboard players set $infestation_submit ff_task_state -1
execute if score $infestation_answer ff_task_state matches 2.. if score $infestation_answer ff_task_state = $infestation_total ff_task_state run function fossil_frights:tasks/hard/infestation/complete
execute if score $infestation_answer ff_task_state matches 2.. unless score $infestation_answer ff_task_state = $infestation_total ff_task_state as @a[tag=ff_infestation_reader,limit=1] run function fossil_frights:tasks/hard/infestation/fail
tag @a remove ff_infestation_reader
