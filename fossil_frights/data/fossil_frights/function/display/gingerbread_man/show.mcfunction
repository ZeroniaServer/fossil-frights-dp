execute unless score #gingerbread_man ff_display_visible matches 1 as @e[limit=1,type=minecraft:item_display,tag=fh_gingerbread_man] run data modify entity @s view_range set value 1
scoreboard players set #gingerbread_man ff_display_visible 1
