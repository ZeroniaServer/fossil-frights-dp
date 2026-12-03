execute unless predicate fossil_frights:game_state/game_running run return 0
execute unless score $meganog_cooldown ff_meganog matches 1.. run return 0
scoreboard players remove $meganog_cooldown ff_meganog 1

execute if score $meganog_evil ff_meganog matches 0 if score $meganog_cooldown ff_meganog matches 1.. run data modify entity @e[type=minecraft:text_display,tag=ff_meganog,limit=1] text set value {score:{name:"$meganog_cooldown",objective:"ff_meganog"},color:"#f6e1b1"}
execute if score $meganog_evil ff_meganog matches 1 if score $meganog_cooldown ff_meganog matches 1.. run data modify entity @e[type=minecraft:text_display,tag=ff_meganog,limit=1] text set value {score:{name:"$meganog_cooldown",objective:"ff_meganog"},color:"#ff8081"}

execute if score $meganog_cooldown ff_meganog matches 0 run data modify entity @e[type=minecraft:text_display,tag=ff_meganog,limit=1] text set value {text:""}

scoreboard players operation $meganog_frame ff_meganog = $meganog_total ff_meganog
scoreboard players operation $meganog_frame ff_meganog -= $meganog_cooldown ff_meganog
scoreboard players operation $meganog_frame ff_meganog *= #8 ff_constant
scoreboard players operation $meganog_frame ff_meganog /= $meganog_total ff_meganog

execute if score $meganog_evil ff_meganog matches 0 if score $meganog_frame ff_meganog matches 1 unless score $meganog_frame ff_meganog = $meganog_frame_last ff_meganog run item modify entity @e[type=minecraft:item_display,tag=ff_meganog,limit=1] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"fossil_frights:items/frightmas/meganog/1"}}
execute if score $meganog_evil ff_meganog matches 0 if score $meganog_frame ff_meganog matches 2 unless score $meganog_frame ff_meganog = $meganog_frame_last ff_meganog run item modify entity @e[type=minecraft:item_display,tag=ff_meganog,limit=1] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"fossil_frights:items/frightmas/meganog/2"}}
execute if score $meganog_evil ff_meganog matches 0 if score $meganog_frame ff_meganog matches 3 unless score $meganog_frame ff_meganog = $meganog_frame_last ff_meganog run item modify entity @e[type=minecraft:item_display,tag=ff_meganog,limit=1] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"fossil_frights:items/frightmas/meganog/3"}}
execute if score $meganog_evil ff_meganog matches 0 if score $meganog_frame ff_meganog matches 4 unless score $meganog_frame ff_meganog = $meganog_frame_last ff_meganog run item modify entity @e[type=minecraft:item_display,tag=ff_meganog,limit=1] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"fossil_frights:items/frightmas/meganog/4"}}
execute if score $meganog_evil ff_meganog matches 0 if score $meganog_frame ff_meganog matches 5 unless score $meganog_frame ff_meganog = $meganog_frame_last ff_meganog run item modify entity @e[type=minecraft:item_display,tag=ff_meganog,limit=1] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"fossil_frights:items/frightmas/meganog/5"}}
execute if score $meganog_evil ff_meganog matches 0 if score $meganog_frame ff_meganog matches 6 unless score $meganog_frame ff_meganog = $meganog_frame_last ff_meganog run item modify entity @e[type=minecraft:item_display,tag=ff_meganog,limit=1] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"fossil_frights:items/frightmas/meganog/6"}}
execute if score $meganog_evil ff_meganog matches 0 if score $meganog_frame ff_meganog matches 7 unless score $meganog_frame ff_meganog = $meganog_frame_last ff_meganog run item modify entity @e[type=minecraft:item_display,tag=ff_meganog,limit=1] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"fossil_frights:items/frightmas/meganog/7"}}

execute if score $meganog_evil ff_meganog matches 1 if score $meganog_frame ff_meganog matches 1 unless score $meganog_frame ff_meganog = $meganog_frame_last ff_meganog run item modify entity @e[type=minecraft:item_display,tag=ff_meganog,limit=1] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"fossil_frights:items/frightmas/meganog/evil1"}}
execute if score $meganog_evil ff_meganog matches 1 if score $meganog_frame ff_meganog matches 2 unless score $meganog_frame ff_meganog = $meganog_frame_last ff_meganog run item modify entity @e[type=minecraft:item_display,tag=ff_meganog,limit=1] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"fossil_frights:items/frightmas/meganog/evil2"}}
execute if score $meganog_evil ff_meganog matches 1 if score $meganog_frame ff_meganog matches 3 unless score $meganog_frame ff_meganog = $meganog_frame_last ff_meganog run item modify entity @e[type=minecraft:item_display,tag=ff_meganog,limit=1] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"fossil_frights:items/frightmas/meganog/evil3"}}
execute if score $meganog_evil ff_meganog matches 1 if score $meganog_frame ff_meganog matches 4 unless score $meganog_frame ff_meganog = $meganog_frame_last ff_meganog run item modify entity @e[type=minecraft:item_display,tag=ff_meganog,limit=1] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"fossil_frights:items/frightmas/meganog/evil4"}}
execute if score $meganog_evil ff_meganog matches 1 if score $meganog_frame ff_meganog matches 5 unless score $meganog_frame ff_meganog = $meganog_frame_last ff_meganog run item modify entity @e[type=minecraft:item_display,tag=ff_meganog,limit=1] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"fossil_frights:items/frightmas/meganog/evil5"}}
execute if score $meganog_evil ff_meganog matches 1 if score $meganog_frame ff_meganog matches 6 unless score $meganog_frame ff_meganog = $meganog_frame_last ff_meganog run item modify entity @e[type=minecraft:item_display,tag=ff_meganog,limit=1] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"fossil_frights:items/frightmas/meganog/evil6"}}
execute if score $meganog_evil ff_meganog matches 1 if score $meganog_frame ff_meganog matches 7 unless score $meganog_frame ff_meganog = $meganog_frame_last ff_meganog run item modify entity @e[type=minecraft:item_display,tag=ff_meganog,limit=1] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"fossil_frights:items/frightmas/meganog/evil7"}}

scoreboard players operation $meganog_frame_last ff_meganog = $meganog_frame ff_meganog

execute if score $meganog_cooldown ff_meganog matches 0 in minecraft:overworld as @e[type=minecraft:interaction,tag=ff_meganog,limit=1] at @s run playsound minecraft:entity.witch.drink block @a[distance=..8] ~ ~ ~ 1 1

execute if score $meganog_evil ff_meganog matches 0 if score $meganog_cooldown ff_meganog matches 0 run item modify entity @e[type=minecraft:item_display,tag=ff_meganog,limit=1] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"fossil_frights:items/frightmas/meganog/8"}}
execute if score $meganog_evil ff_meganog matches 1 if score $meganog_cooldown ff_meganog matches 0 run item modify entity @e[type=minecraft:item_display,tag=ff_meganog,limit=1] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"fossil_frights:items/frightmas/meganog/evil8"}}

execute if score $meganog_cooldown ff_meganog matches 0 if predicate fossil_frights:game_state/heist_mode_active run schedule function fossil_frights:game/meganog/evil_tick 1t replace
execute if score $meganog_cooldown ff_meganog matches 1.. run schedule function fossil_frights:game/meganog/cooldown 1s replace
