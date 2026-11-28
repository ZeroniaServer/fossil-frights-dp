execute unless score #poster_tube ff_display_visible matches 0 as @e[limit=1,type=minecraft:item_display,tag=fh_poster_tube] run data modify entity @s view_range set value 0
execute unless score #poster_tube ff_display_visible matches 0 run setblock -21 81 14 minecraft:air strict
scoreboard players set #poster_tube ff_display_visible 0
