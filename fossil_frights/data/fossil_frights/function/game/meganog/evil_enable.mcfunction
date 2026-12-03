scoreboard players set $meganog_evil ff_meganog 1
item modify entity @e[type=minecraft:item_display,tag=ff_meganog,limit=1] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"fossil_frights:items/frightmas/meganog/evil8"}}
playsound minecraft:block.brewing_stand.brew block @a[distance=..12] ~ ~ ~ 1 1
