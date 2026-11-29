tag @a[tag=ff_defrost_timeline_display,predicate=!fossil_frights:player/defrost_timeline_eligible] remove ff_defrost_timeline_display
execute as @a[gamemode=!spectator,predicate=fossil_frights:player/defrost_timeline_eligible] at @s run function fossil_frights:tasks/hard/defrost_timeline/player_tick
