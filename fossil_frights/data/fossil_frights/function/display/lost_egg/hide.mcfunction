execute unless score #lost_egg ff_display_visible matches 0 as @e[limit=1,type=minecraft:item_display,tag=fh_lost_egg] run data modify entity @s view_range set value 0
scoreboard players set #lost_egg ff_display_visible 0
