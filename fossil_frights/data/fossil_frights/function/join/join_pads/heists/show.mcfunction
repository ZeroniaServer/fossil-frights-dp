particle minecraft:dust{color:[1.0,0.1,0.1],scale:0.65} -2.125 80.1 7.0 0.0 1.8 0.0 0.005 2 force @a[predicate=!fossil_frights:player/is_playing]
particle minecraft:dust{color:[1.0,0.1,0.1],scale:0.65} -0.875 80.1 7.0 0.85 1.8 0.0 0.005 3 force @a[predicate=!fossil_frights:player/is_playing]
particle minecraft:dust{color:[1.0,0.1,0.1],scale:0.65} -2.125 80.1 8.0 0.0 1.8 0.85 0.005 3 force @a[predicate=!fossil_frights:player/is_playing]
particle minecraft:dust{color:[1.0,0.1,0.1],scale:0.65} 0.375 80.1 8.0 0.0 1.8 0.85 0.005 3 force @a[predicate=!fossil_frights:player/is_playing]
particle minecraft:dust{color:[1.0,0.1,0.1],scale:0.65} -2.125 80.1 9.0 0.0 1.8 0.0 0.005 2 force @a[predicate=!fossil_frights:player/is_playing]
particle minecraft:dust{color:[1.0,0.1,0.1],scale:0.65} -0.875 80.1 9.0 0.85 1.8 0.0 0.005 3 force @a[predicate=!fossil_frights:player/is_playing]
particle minecraft:dust{color:[1.0,0.9,0.2],scale:0.65} 1.75 80.1 7.0 0.85 1.8 0.0 0.005 3 force @a[predicate=!fossil_frights:player/is_playing]
particle minecraft:dust{color:[1.0,0.9,0.2],scale:0.65} 3.0 80.1 7.0 0.0 1.8 0.0 0.005 2 force @a[predicate=!fossil_frights:player/is_playing]
particle minecraft:dust{color:[1.0,0.9,0.2],scale:0.65} 0.5 80.1 8.0 0.0 1.8 0.85 0.005 3 force @a[predicate=!fossil_frights:player/is_playing]
particle minecraft:dust{color:[1.0,0.9,0.2],scale:0.65} 3.0 80.1 8.0 0.0 1.8 0.85 0.005 3 force @a[predicate=!fossil_frights:player/is_playing]
particle minecraft:dust{color:[1.0,0.9,0.2],scale:0.65} 1.75 80.1 9.0 0.85 1.8 0.0 0.005 3 force @a[predicate=!fossil_frights:player/is_playing]
particle minecraft:dust{color:[1.0,0.9,0.2],scale:0.65} 3.0 80.1 9.0 0.0 1.8 0.0 0.005 2 force @a[predicate=!fossil_frights:player/is_playing]

# Thief pad label
execute if predicate fossil_frights:game_state/duel_mode_active if score $duel_thieves ff_game_state matches 2.. as @e[type=minecraft:text_display,tag=ff_join_thief_label,tag=!ff_join_team_full] run data modify entity @s text set value [{text:"",color:"red",extra:[{text:"",font:"fossil_frights:icons"},{text:" ",font:"minecraft:default"},{translate:"ff.heists.team_full",fallback:"Team Full",font:"fossil_frights:small_caps"}]}]
execute if predicate fossil_frights:game_state/duel_mode_active if score $duel_thieves ff_game_state matches 2.. run tag @e[type=minecraft:text_display,tag=ff_join_thief_label,tag=!ff_join_team_full] add ff_join_team_full
execute if predicate fossil_frights:game_state/duel_mode_active if score $duel_thieves ff_game_state matches ..1 as @e[type=minecraft:text_display,tag=ff_join_thief_label,tag=ff_join_team_full] run data modify entity @s text set value {color:"red",font:"fossil_frights:small_caps",translate:"ff.heists.thieves"}
execute if predicate fossil_frights:game_state/duel_mode_active if score $duel_thieves ff_game_state matches ..1 run tag @e[type=minecraft:text_display,tag=ff_join_thief_label,tag=ff_join_team_full] remove ff_join_team_full
execute unless predicate fossil_frights:game_state/duel_mode_active as @e[type=minecraft:text_display,tag=ff_join_thief_label,tag=ff_join_team_full] run data modify entity @s text set value {color:"red",font:"fossil_frights:small_caps",translate:"ff.heists.thieves"}
execute unless predicate fossil_frights:game_state/duel_mode_active run tag @e[type=minecraft:text_display,tag=ff_join_thief_label,tag=ff_join_team_full] remove ff_join_team_full

# Guard pad label
execute if predicate fossil_frights:game_state/duel_mode_active if score $duel_guards ff_game_state matches 2.. as @e[type=minecraft:text_display,tag=ff_join_guard_label,tag=!ff_join_team_full] run data modify entity @s text set value [{text:"",color:"yellow",extra:[{text:"",font:"fossil_frights:icons"},{text:" ",font:"minecraft:default"},{translate:"ff.heists.team_full",fallback:"Team Full",font:"fossil_frights:small_caps"}]}]
execute if predicate fossil_frights:game_state/duel_mode_active if score $duel_guards ff_game_state matches 2.. run tag @e[type=minecraft:text_display,tag=ff_join_guard_label,tag=!ff_join_team_full] add ff_join_team_full
execute if predicate fossil_frights:game_state/duel_mode_active if score $duel_guards ff_game_state matches ..1 as @e[type=minecraft:text_display,tag=ff_join_guard_label,tag=ff_join_team_full] run data modify entity @s text set value {color:"yellow",font:"fossil_frights:small_caps",translate:"ff.heists.guards"}
execute if predicate fossil_frights:game_state/duel_mode_active if score $duel_guards ff_game_state matches ..1 run tag @e[type=minecraft:text_display,tag=ff_join_guard_label,tag=ff_join_team_full] remove ff_join_team_full
execute unless predicate fossil_frights:game_state/duel_mode_active as @e[type=minecraft:text_display,tag=ff_join_guard_label,tag=ff_join_team_full] run data modify entity @s text set value {color:"yellow",font:"fossil_frights:small_caps",translate:"ff.heists.guards"}
execute unless predicate fossil_frights:game_state/duel_mode_active run tag @e[type=minecraft:text_display,tag=ff_join_guard_label,tag=ff_join_team_full] remove ff_join_team_full
