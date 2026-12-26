execute as @e[type=minecraft:item_display,tag=ff_final_screen.interference,predicate=fossil_frights:entity/periodic_tick/3] if predicate {type:"minecraft:random_chance",chance:0.5} run kill @s
execute as @e[type=minecraft:item_display,tag=ff_final_screen.interference,predicate=fossil_frights:entity/periodic_tick/3] run item modify entity @s contents {type:"minecraft:set_custom_model_data",floats:{values:[{type:"minecraft:from_int",input:{type:"minecraft:uniform",min:0,max:7}}],mode:"replace_all"}}

execute if entity @e[limit=1,type=minecraft:item_display,tag=ff_final_screen.interference] run schedule function fossil_frights:tasks/final/final_task/screen/interference/tick 1t
