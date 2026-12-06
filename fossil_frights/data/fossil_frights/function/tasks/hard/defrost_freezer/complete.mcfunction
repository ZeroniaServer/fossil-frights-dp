execute unless score $defrost_freezer_sel ff_task_state matches 1 run return 0
execute unless score $defrost_freezer_done ff_task_state matches 0 run return 0
data modify storage fossil_frights:tasks complete.task_name set value "defrost_freezer"
execute positioned -13.5 73.5 41.5 run playsound minecraft:block.glass.break block @a[tag=ff_frights_feedback_viewer,distance=..20] ~ ~ ~ 0.45 1.8
execute positioned -13.5 73.5 41.5 run playsound minecraft:entity.player.hurt_freeze block @a[tag=ff_frights_feedback_viewer,distance=..20] ~ ~ ~ 0.75 1.2
execute positioned -13.5 73.5 41.5 run particle minecraft:snowflake ~ ~ ~ 0.3 0.35 0.3 0.02 22 force
execute positioned -13.5 73.5 41.5 run particle minecraft:item{item:"minecraft:snowball"} ~ ~ ~ 0.2 0.3 0.2 0.06 12 force
function fossil_frights:tasks/messages/show_complete_macro with storage fossil_frights:tasks complete
scoreboard players add $task_completed_total ff_task_state 1
clear @a[predicate=fossil_frights:player/team/guard] minecraft:written_book[minecraft:custom_data~{ff_task_book:{id:"defrost_freezer"}}] 1
scoreboard players set $defrost_freezer_done ff_task_state 1
function fossil_frights:tasks/hard/defrost_freezer/cleanup
function fossil_frights:tasks/tracker/refresh
function fossil_frights:tasks/check_day_complete
