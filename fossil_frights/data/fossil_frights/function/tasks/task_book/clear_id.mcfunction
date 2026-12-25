$clear @a[predicate=fossil_frights:player/is_playing] *[custom_data~{ff_task_book:{id:"$(id)"}}]
$execute as @e[type=item] if items entity @s contents *[custom_data~{ff_task_book:{id:"$(id)"}}] run kill @s
$item fill block 18 71 29 {type:"filtered",slot_source:{type:"slot_range",slots:"container.*"},item_filter:{predicates:{custom_data:{ff_task_book:{id:"$(id)"}}}}} with air
