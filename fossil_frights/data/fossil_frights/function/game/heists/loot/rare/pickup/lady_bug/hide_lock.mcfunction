execute if entity @e[limit=1,type=minecraft:item_display,tag=ff_lock_lady_bug] run particle minecraft:item{item:{id:"minecraft:stone",components:{"minecraft:item_model":"fossil_frights:display/general/lock"}}} -24.9 95.6 77.5 0 0.15 0.15 0.1 8
kill @e[type=minecraft:item_display,tag=ff_lock_lady_bug]
execute positioned -24.9375 95.0 77.5 run kill @e[type=minecraft:interaction,tag=ff_lock_click,distance=..1]
