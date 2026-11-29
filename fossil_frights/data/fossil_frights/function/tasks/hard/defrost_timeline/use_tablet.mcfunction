tag @a remove ff_defrost_timeline_display
particle minecraft:flame ~ ~1 ~ 0.35 0.5 0.35 0.02 18 force @s
playsound minecraft:block.fire.extinguish player @s ~ ~ ~ 0.8 1.2
scoreboard players add $defrost_count ff_task_state 1
execute if items entity @s weapon.mainhand *[custom_data~{itemID:"fire_tablet"}] run return run function fossil_frights:tasks/hard/defrost_timeline/use_mainhand
function fossil_frights:tasks/hard/defrost_timeline/use_offhand
