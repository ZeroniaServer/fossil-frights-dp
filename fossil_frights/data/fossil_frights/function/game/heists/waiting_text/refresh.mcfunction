execute unless predicate fossil_frights:game_state/heist_mode_active run return run function fossil_frights:game/heists/waiting_text/hide
execute unless entity @e[type=minecraft:text_display,tag=ff_heist_waiting_for_guards,limit=1] run summon minecraft:text_display -1.0 111.0 52.55 {Tags:["ff_heist_waiting_for_guards"],text:"",billboard:"fixed",Rotation:[0,0],background:1073741824,default_background:true,shadow:true,brightness:{sky:15,block:15},transformation:{right_rotation:[0,0,0,1],left_rotation:[0,0,0,1],translation:[0,0,0],scale:[0.8,0.8,0.8]},width:5,height:0.5}
tp @e[type=minecraft:text_display,tag=ff_heist_waiting_for_guards,tag=!ff_heist_ready_position_v4] -1.0 111.0 52.55
tag @e[type=minecraft:text_display,tag=ff_heist_waiting_for_guards,tag=!ff_heist_ready_position_v4] add ff_heist_ready_position_v4
scoreboard players operation $heist_flash ff_heist = $heist_wait_ticks ff_heist
scoreboard players operation $heist_flash ff_heist %= #20 ff_constant
execute if score $heist_round_active ff_game_state matches 1 run data modify entity @e[type=minecraft:text_display,tag=ff_heist_waiting_for_guards,limit=1] text set value {"translate":"ff.heist.game_starting","color":"green","italic":false}
execute if score $heist_round_active ff_game_state matches 1 run kill @e[type=minecraft:text_display,tag=ff_heist_ready_button]
execute if score $heist_round_active ff_game_state matches 1 run kill @e[type=minecraft:text_display,tag=ff_heist_bounty_locked]
execute if score $heist_round_active ff_game_state matches 1 run kill @e[type=minecraft:interaction,tag=ff_heist_waiting_text_click]
execute if score $heist_round_active ff_game_state matches 1 run function fossil_frights:game/heists/waiting_text/bounty/hide
execute if score $heist_round_active ff_game_state matches 1 run return 0
execute unless entity @a[limit=1,predicate=fossil_frights:player/team/thief] run data modify entity @e[type=minecraft:text_display,tag=ff_heist_waiting_for_guards,limit=1] text set value {"translate":"ff.heist.waiting_for_thief","color":"yellow","italic":false}
execute unless entity @a[limit=1,predicate=fossil_frights:player/team/thief] run kill @e[type=minecraft:text_display,tag=ff_heist_ready_button]
execute unless entity @a[limit=1,predicate=fossil_frights:player/team/thief] run kill @e[type=minecraft:text_display,tag=ff_heist_bounty_locked]
execute unless entity @a[limit=1,predicate=fossil_frights:player/team/thief] run kill @e[type=minecraft:interaction,tag=ff_heist_waiting_text_click]
execute unless entity @a[limit=1,predicate=fossil_frights:player/team/thief] run function fossil_frights:game/heists/waiting_text/bounty/hide
execute unless entity @a[limit=1,predicate=fossil_frights:player/team/thief] run return 0
execute unless entity @a[limit=1,predicate=fossil_frights:player/team/guard] run data modify entity @e[type=minecraft:text_display,tag=ff_heist_waiting_for_guards,limit=1] text set value {"translate":"ff.heist.waiting_for_guard","color":"gray","italic":false}
execute unless entity @a[limit=1,predicate=fossil_frights:player/team/guard] run kill @e[type=minecraft:text_display,tag=ff_heist_ready_button]
execute unless entity @a[limit=1,predicate=fossil_frights:player/team/guard] run kill @e[type=minecraft:text_display,tag=ff_heist_bounty_locked]
execute unless entity @a[limit=1,predicate=fossil_frights:player/team/guard] run kill @e[type=minecraft:interaction,tag=ff_heist_waiting_text_click]
execute unless entity @a[limit=1,predicate=fossil_frights:player/team/guard] run function fossil_frights:game/heists/waiting_text/bounty/hide
execute unless entity @a[limit=1,predicate=fossil_frights:player/team/guard] run return 0
execute if score $heist_thieves_ready ff_game_state matches 1 run data modify entity @e[type=minecraft:text_display,tag=ff_heist_waiting_for_guards,limit=1] text set value {"translate":"ff.heist.waiting_for_guards_hologram","color":"gray","italic":false}
execute unless score $heist_thieves_ready ff_game_state matches 1 if score $heist_flash ff_heist matches ..9 run data modify entity @e[type=minecraft:text_display,tag=ff_heist_waiting_for_guards,limit=1] text set value {"translate":"ff.heist.click_to_ready","color":"yellow","italic":false}
execute unless score $heist_thieves_ready ff_game_state matches 1 if score $heist_flash ff_heist matches 10.. run data modify entity @e[type=minecraft:text_display,tag=ff_heist_waiting_for_guards,limit=1] text set value {"translate":"ff.heist.click_to_ready","color":"white","italic":false}
execute unless entity @e[type=minecraft:text_display,tag=ff_heist_ready_button,limit=1] run summon minecraft:text_display -1.0 110.7 52.55 {Tags:["ff_heist_ready_button"],text:"",billboard:"fixed",Rotation:[0,0],background:1073741824,default_background:true,shadow:true,brightness:{sky:15,block:15},transformation:{right_rotation:[0,0,0,1],left_rotation:[0,0,0,1],translation:[0,0,0],scale:[0.8,0.8,0.8]},width:5,height:0.5}
tp @e[type=minecraft:text_display,tag=ff_heist_ready_button,tag=!ff_heist_ready_position_v4] -1.0 110.7 52.55
tag @e[type=minecraft:text_display,tag=ff_heist_ready_button,tag=!ff_heist_ready_position_v4] add ff_heist_ready_position_v4
execute if score $heist_thieves_ready ff_game_state matches 1 run data modify entity @e[type=minecraft:text_display,tag=ff_heist_ready_button,limit=1] text set value {"translate":"ff.button.heist_unready","font":"fossil_frights:chat_buttons","color":"white","italic":false}
execute unless score $heist_thieves_ready ff_game_state matches 1 run data modify entity @e[type=minecraft:text_display,tag=ff_heist_ready_button,limit=1] text set value {"translate":"ff.button.heist_ready","font":"fossil_frights:chat_buttons","color":"white","italic":false}
execute unless entity @e[type=minecraft:interaction,tag=ff_heist_waiting_text_click,limit=1] run summon minecraft:interaction -1.0 110.65 51.500 {height:0.5f,response:1b,width:2.0f,Tags:["ff_heist_waiting_text_click"]}
tp @e[type=minecraft:interaction,tag=ff_heist_waiting_text_click,tag=!ff_heist_ready_position_v4] -1.0 110.65 51.500
execute as @e[type=minecraft:interaction,tag=ff_heist_waiting_text_click,tag=!ff_heist_ready_position_v4] run data merge entity @s {height:0.5f,width:2.0f}
tag @e[type=minecraft:interaction,tag=ff_heist_waiting_text_click,tag=!ff_heist_ready_position_v4] add ff_heist_ready_position_v4
execute if predicate fossil_frights:game_state/duel_mode_active run function fossil_frights:game/heists/waiting_text/bounty/hide
execute if predicate fossil_frights:game_state/duel_mode_active unless entity @e[type=minecraft:text_display,tag=ff_heist_bounty_locked,limit=1] run summon text_display -1.0 110.35 52.55 {Tags:["ff_heist_bounty_locked"],text:{translate:"ff.heist.bounty_locked",with:[{"text":"","font":"fossil_frights:icons"}],"color":"red","italic":false},billboard:"fixed",Rotation:[0,0],background:1073741824,default_background:true,shadow:true,brightness:{sky:15,block:15},transformation:{right_rotation:[0,0,0,1],left_rotation:[0,0,0,1],translation:[0,0,0],scale:[0.8,0.8,0.8]},width:5,height:0.5}
execute unless predicate fossil_frights:game_state/duel_mode_active run function fossil_frights:game/heists/waiting_text/bounty/refresh
