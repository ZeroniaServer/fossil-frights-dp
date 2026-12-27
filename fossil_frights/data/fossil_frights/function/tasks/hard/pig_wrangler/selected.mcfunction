execute if score $pig_wrangler_sel ff_task_state matches 0 run scoreboard players add $task_selected_total ff_task_state 1
execute if score $pig_wrangler_sel ff_task_state matches 0 run loot insert 18 68 29 loot fossil_frights:items/task_books/hard/pig_wrangler
execute if score $pig_wrangler_sel ff_task_state matches 0 run function fossil_frights:tasks/task_book_shelf/update
scoreboard players set $pig_wrangler_sel ff_task_state 1
scoreboard players set $pig_wrangler_done ff_task_state 0
scoreboard players set $pig_wrangler_in_pen ff_task_state 0
scoreboard players set $pig_wrangler_fed ff_task_state 0
scoreboard players set $pig_wrangler_tower_seen ff_task_state 0

execute as @e[type=minecraft:pig,tag=ff_pig_wrangler_pig] run function fossil_frights:entity/kill_discretely
scoreboard players reset #pig_wrangler_pig_is_saddled ff_global

execute store result score #location ff_dummy run random value 1..3
execute if score #location ff_dummy matches 1 run summon minecraft:pig 60 82 74 {Tags:["ff_pig_wrangler_pig","ff_pig_wrangler_homebound","ff_pig_wrangler_pig.active"],Team:"ff_pink_pig",Invulnerable:true,PersistenceRequired:true,home_pos:[60,82,74],home_radius:5}
execute if score #location ff_dummy matches 2 run summon minecraft:pig 37 80 55 {Tags:["ff_pig_wrangler_pig","ff_pig_wrangler_homebound","ff_pig_wrangler_pig.active"],Team:"ff_pink_pig",Invulnerable:true,PersistenceRequired:true,home_pos:[37,80,55],home_radius:5}
execute if score #location ff_dummy matches 3 run summon minecraft:pig 5 80 57 {Tags:["ff_pig_wrangler_pig","ff_pig_wrangler_homebound","ff_pig_wrangler_pig.active"],Team:"ff_pink_pig",Invulnerable:true,PersistenceRequired:true,home_pos:[5,80,57],home_radius:5}
function fossil_frights:tasks/tracker/refresh
