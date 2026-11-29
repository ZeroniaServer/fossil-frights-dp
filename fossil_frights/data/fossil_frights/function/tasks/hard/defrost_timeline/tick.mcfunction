tag @a[tag=ff_defrost_timeline_display,gamemode=!spectator,predicate=!fossil_frights:player/defrost_timeline_eligible] remove ff_defrost_timeline_display
tag @a[tag=ff_defrost_timeline_display,gamemode=spectator,tag=ff_tutorial] remove ff_defrost_timeline_display
execute as @a[gamemode=!spectator,predicate=fossil_frights:player/defrost_timeline_eligible] at @s run function fossil_frights:tasks/hard/defrost_timeline/player_tick
execute if score $defrost_timeline_done ff_task_state matches 0 if entity @a[gamemode=!spectator,predicate=fossil_frights:player/defrost_timeline_eligible,limit=1] as @a[gamemode=spectator,tag=!ff_tutorial] run function fossil_frights:tasks/hard/defrost_timeline/display_tick
execute unless entity @a[gamemode=!spectator,predicate=fossil_frights:player/defrost_timeline_eligible,limit=1] run tag @a[gamemode=spectator,tag=ff_defrost_timeline_display] remove ff_defrost_timeline_display
