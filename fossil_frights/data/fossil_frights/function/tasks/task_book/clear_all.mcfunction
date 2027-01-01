clear @a[predicate=fossil_frights:player/is_playing] *[custom_data~{ff_task_book:{}}]
execute as @e[type=item] if items entity @s contents *[custom_data~{ff_task_book:{}}] run kill @s
function fossil_frights:tasks/task_book_shelf/clear
