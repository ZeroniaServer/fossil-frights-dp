schedule clear fossil_frights:game/meganog/cooldown
schedule clear fossil_frights:game/meganog/drain
schedule clear fossil_frights:game/meganog/evil_tick
scoreboard players set $meganog_evil ff_meganog 0
scoreboard players set $meganog_cooldown ff_meganog 0
execute in minecraft:overworld positioned 9 70 49 run kill @e[type=minecraft:interaction,tag=ff_meganog,distance=..0.1]
execute in minecraft:overworld positioned 9.5 70 49.5 unless entity @e[type=minecraft:interaction,tag=ff_meganog,distance=..0.1,limit=1] run summon minecraft:interaction ~ ~ ~ {Tags:["ff_meganog"],width:0.6f,height:0.75f,response:1b}
item modify entity @e[type=minecraft:item_display,tag=ff_meganog,limit=1] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"fossil_frights:items/frightmas/meganog/8"}}
data modify entity @e[type=minecraft:text_display,tag=ff_meganog,limit=1] text set value {text:""}
execute if predicate fossil_frights:game_state/heist_mode_active run schedule function fossil_frights:game/meganog/evil_tick 1t replace
