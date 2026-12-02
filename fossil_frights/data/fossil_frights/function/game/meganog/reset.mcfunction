schedule clear fossil_frights:game/meganog/cooldown
schedule clear fossil_frights:game/meganog/drain
schedule clear fossil_frights:game/meganog/evil_tick
scoreboard players set $meganog_evil ff_meganog 0
scoreboard players set $meganog_cooldown ff_meganog 0
kill @e[type=minecraft:interaction,tag=ff_meganog]
item modify entity @e[type=minecraft:item_display,tag=ff_meganog,limit=1] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"fossil_frights:items/frightmas/meganog/8"}}
data modify entity @e[type=minecraft:text_display,tag=ff_meganog,limit=1] text set value {text:""}
