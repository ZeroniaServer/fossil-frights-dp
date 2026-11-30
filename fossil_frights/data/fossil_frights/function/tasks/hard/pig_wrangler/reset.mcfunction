execute as @e[type=minecraft:pig,tag=ff_pig_wrangler_pig] run function fossil_frights:util/entity/kill_discretely
scoreboard players set $pig_wrangler_in_pen ff_task_state 0
scoreboard players set $pig_wrangler_fed ff_task_state 0
scoreboard players set $pig_wrangler_tower_seen ff_task_state 0
