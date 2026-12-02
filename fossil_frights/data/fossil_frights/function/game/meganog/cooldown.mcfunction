execute unless predicate fossil_frights:game_state/game_running run return 0
execute unless score $meganog_cooldown ff_heist matches 1.. run return 0
scoreboard players remove $meganog_cooldown ff_heist 1
execute if score $meganog_cooldown ff_heist matches 1 run data modify entity @e[type=minecraft:text_display,tag=ff_meganog,limit=1] text set value {text:"1"}
execute if score $meganog_cooldown ff_heist matches 2 run data modify entity @e[type=minecraft:text_display,tag=ff_meganog,limit=1] text set value {text:"2"}
execute if score $meganog_cooldown ff_heist matches 3 run data modify entity @e[type=minecraft:text_display,tag=ff_meganog,limit=1] text set value {text:"3"}
execute if score $meganog_cooldown ff_heist matches 4 run data modify entity @e[type=minecraft:text_display,tag=ff_meganog,limit=1] text set value {text:"4"}
execute if score $meganog_cooldown ff_heist matches 5 run data modify entity @e[type=minecraft:text_display,tag=ff_meganog,limit=1] text set value {text:"5"}
execute if score $meganog_cooldown ff_heist matches 6 run data modify entity @e[type=minecraft:text_display,tag=ff_meganog,limit=1] text set value {text:"6"}
execute if score $meganog_cooldown ff_heist matches 7 run data modify entity @e[type=minecraft:text_display,tag=ff_meganog,limit=1] text set value {text:"7"}
execute if score $meganog_cooldown ff_heist matches 8 run data modify entity @e[type=minecraft:text_display,tag=ff_meganog,limit=1] text set value {text:"8"}
execute if score $meganog_cooldown ff_heist matches 9 run data modify entity @e[type=minecraft:text_display,tag=ff_meganog,limit=1] text set value {text:"9"}
execute if score $meganog_cooldown ff_heist matches 10 run data modify entity @e[type=minecraft:text_display,tag=ff_meganog,limit=1] text set value {text:"10"}
execute if score $meganog_cooldown ff_heist matches 11 run data modify entity @e[type=minecraft:text_display,tag=ff_meganog,limit=1] text set value {text:"11"}
execute if score $meganog_cooldown ff_heist matches 12 run data modify entity @e[type=minecraft:text_display,tag=ff_meganog,limit=1] text set value {text:"12"}
execute if score $meganog_cooldown ff_heist matches 13 run data modify entity @e[type=minecraft:text_display,tag=ff_meganog,limit=1] text set value {text:"13"}
execute if score $meganog_cooldown ff_heist matches 14 run data modify entity @e[type=minecraft:text_display,tag=ff_meganog,limit=1] text set value {text:"14"}
execute if score $meganog_cooldown ff_heist matches 15 run data modify entity @e[type=minecraft:text_display,tag=ff_meganog,limit=1] text set value {text:"15"}
execute if score $meganog_cooldown ff_heist matches 16 run data modify entity @e[type=minecraft:text_display,tag=ff_meganog,limit=1] text set value {text:"16"}
execute if score $meganog_cooldown ff_heist matches 17 run data modify entity @e[type=minecraft:text_display,tag=ff_meganog,limit=1] text set value {text:"17"}
execute if score $meganog_cooldown ff_heist matches 18 run data modify entity @e[type=minecraft:text_display,tag=ff_meganog,limit=1] text set value {text:"18"}
execute if score $meganog_cooldown ff_heist matches 19 run data modify entity @e[type=minecraft:text_display,tag=ff_meganog,limit=1] text set value {text:"19"}
execute if score $meganog_cooldown ff_heist matches 20 run data modify entity @e[type=minecraft:text_display,tag=ff_meganog,limit=1] text set value {text:"20"}
execute if score $meganog_cooldown ff_heist matches 21 run data modify entity @e[type=minecraft:text_display,tag=ff_meganog,limit=1] text set value {text:"21"}
execute if score $meganog_cooldown ff_heist matches 22 run data modify entity @e[type=minecraft:text_display,tag=ff_meganog,limit=1] text set value {text:"22"}
execute if score $meganog_cooldown ff_heist matches 23 run data modify entity @e[type=minecraft:text_display,tag=ff_meganog,limit=1] text set value {text:"23"}
execute if score $meganog_cooldown ff_heist matches 24 run data modify entity @e[type=minecraft:text_display,tag=ff_meganog,limit=1] text set value {text:"24"}
execute if score $meganog_cooldown ff_heist matches 25 run data modify entity @e[type=minecraft:text_display,tag=ff_meganog,limit=1] text set value {text:"25"}
execute if score $meganog_cooldown ff_heist matches 26 run data modify entity @e[type=minecraft:text_display,tag=ff_meganog,limit=1] text set value {text:"26"}
execute if score $meganog_cooldown ff_heist matches 27 run data modify entity @e[type=minecraft:text_display,tag=ff_meganog,limit=1] text set value {text:"27"}
execute if score $meganog_cooldown ff_heist matches 28 run data modify entity @e[type=minecraft:text_display,tag=ff_meganog,limit=1] text set value {text:"28"}
execute if score $meganog_cooldown ff_heist matches 29 run data modify entity @e[type=minecraft:text_display,tag=ff_meganog,limit=1] text set value {text:"29"}
execute if score $meganog_cooldown ff_heist matches 0 run data modify entity @e[type=minecraft:text_display,tag=ff_meganog,limit=1] text set value {text:""}
execute if score $meganog_cooldown ff_heist matches 26 run item modify entity @e[type=minecraft:item_display,tag=ff_meganog,limit=1] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"fossil_frights:items/frightmas/meganog/1"}}
execute if score $meganog_cooldown ff_heist matches 22 run item modify entity @e[type=minecraft:item_display,tag=ff_meganog,limit=1] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"fossil_frights:items/frightmas/meganog/2"}}
execute if score $meganog_cooldown ff_heist matches 18 run item modify entity @e[type=minecraft:item_display,tag=ff_meganog,limit=1] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"fossil_frights:items/frightmas/meganog/3"}}
execute if score $meganog_cooldown ff_heist matches 15 run item modify entity @e[type=minecraft:item_display,tag=ff_meganog,limit=1] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"fossil_frights:items/frightmas/meganog/4"}}
execute if score $meganog_cooldown ff_heist matches 11 run item modify entity @e[type=minecraft:item_display,tag=ff_meganog,limit=1] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"fossil_frights:items/frightmas/meganog/5"}}
execute if score $meganog_cooldown ff_heist matches 7 run item modify entity @e[type=minecraft:item_display,tag=ff_meganog,limit=1] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"fossil_frights:items/frightmas/meganog/6"}}
execute if score $meganog_cooldown ff_heist matches 3 run item modify entity @e[type=minecraft:item_display,tag=ff_meganog,limit=1] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"fossil_frights:items/frightmas/meganog/7"}}
execute if score $meganog_cooldown ff_heist matches 0 in minecraft:overworld as @e[type=minecraft:interaction,tag=ff_meganog,limit=1] at @s run playsound minecraft:entity.witch.drink block @a[distance=..8] ~ ~ ~ 1 1
execute if score $meganog_cooldown ff_heist matches 0 run item modify entity @e[type=minecraft:item_display,tag=ff_meganog,limit=1] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"fossil_frights:items/frightmas/meganog/8"}}
execute if score $meganog_cooldown ff_heist matches 0 if predicate fossil_frights:game_state/heist_mode_active run schedule function fossil_frights:game/meganog/evil_tick 1t replace
execute if score $meganog_cooldown ff_heist matches 1.. run schedule function fossil_frights:game/meganog/cooldown 1s replace
