execute unless score #poster_tube ff_display_visible matches 1 as @e[limit=1,type=minecraft:item_display,tag=fh_poster_tube] run data modify entity @s view_range set value 1
execute unless score #poster_tube ff_display_visible matches 1 run setblock -21 81 14 minecraft:pink_stained_glass_pane[east=true,west=true] strict
scoreboard players set #poster_tube ff_display_visible 1
