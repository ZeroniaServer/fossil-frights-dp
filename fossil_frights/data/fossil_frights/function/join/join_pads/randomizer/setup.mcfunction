execute if predicate fossil_frights:game_state/duel_mode_active if score $heist_duel_round ff_game_state matches 1.. run function fossil_frights:join/join_pads/show/queue
execute if predicate fossil_frights:game_state/duel_mode_active if score $heist_duel_round ff_game_state matches 1.. run return run function fossil_frights:join/join_pads/show/spectator
function fossil_frights:join/join_pads/clear
tag @a remove ff_join_spectator_zone
execute positioned 0.5 80.0 8.0 rotated 0 0 run function fossil_frights:items/util/summon_item_display {loot_table:"fossil_frights:display/join_pads/random_team_beam",nbt:{Tags:["ff_join_random_pad"],brightness:{sky:15,block:15},transformation:{right_rotation:[0,0,0,1],scale:[4.999,1,1.999],left_rotation:[0,0,0,1],translation:[0,0,0]},width:5,height:1}}
summon minecraft:text_display 0.4375 81.0 8.0 {Tags:["ff_join_random_label"],billboard:"center",view_range:10,background:0,shadow:true,text_opacity:255,brightness:{sky:15,block:15},text:{translate:"ff.join.random_team",font:"fossil_frights:small_caps",color:"yellow"},width:2,height:1}
scoreboard players set $join_pad_mode ff_game_state 5
